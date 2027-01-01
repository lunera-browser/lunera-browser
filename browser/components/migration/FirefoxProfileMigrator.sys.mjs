/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

/*
 * Migrates from a Firefox profile in a lossy manner in order to clean up a
 * user's profile.  Data is only migrated where the benefits outweigh the
 * potential problems caused by importing undesired/invalid configurations
 * from the source profile.
 */

import { MigrationUtils } from "resource:///modules/MigrationUtils.sys.mjs";

import { MigratorBase } from "resource:///modules/MigratorBase.sys.mjs";

const lazy = {};

ChromeUtils.defineESModuleGetters(lazy, {
  FileUtils: "resource://gre/modules/FileUtils.sys.mjs",
  PlacesBackups: "resource://gre/modules/PlacesBackups.sys.mjs",
  PlacesUtils: "resource://gre/modules/PlacesUtils.sys.mjs",
  ProfileAge: "resource://gre/modules/ProfileAge.sys.mjs",
  SessionMigration: "resource:///modules/sessionstore/SessionMigration.sys.mjs",
});

/**
 * Firefox profile migrator. Currently, this class only does "pave over"
 * migrations, where various parts of an old profile overwrite a new
 * profile. This is distinct from other migrators which attempt to import
 * old profile data into the existing profile.
 *
 * This migrator is what powers the "Profile Refresh" mechanism.
 */
export class FirefoxProfileMigrator extends MigratorBase {
  static get key() {
    return "firefox";
  }

  static get displayNameL10nID() {
    return "migration-wizard-migrator-display-name-firefox";
  }

  static get brandImage() {
    return "chrome://branding/content/icon128.png";
  }

  /**
   * Return a map of all migratable Firefox profiles.
   *
   * Subclasses can override this to provide profiles from different sources
   * (e.g. selectable profiles instead of toolkit profiles).
   *
   * @returns {Promise<Map<string, object>>} A map keyed by absolute profile path, where
   *   each value is an object with the following properties:
   *   - {string} id - The absolute profile path (same as the key).
   *   - {string} name - The display name of the profile.
   *   - {nsIFile} rootDir - The root directory of the profile.
   */
  async getAllProfiles() {
    let allProfiles = new Map();
    let profileService = Cc[
      "@mozilla.org/toolkit/profile-service;1"
    ].getService(Ci.nsIToolkitProfileService);
    for (let profile of profileService.profiles) {
      let rootDir = profile.rootDir;
      let path = rootDir.path;

      if (
        rootDir.exists() &&
        rootDir.isReadable() &&
        !rootDir.equals(MigrationUtils.profileStartup.directory)
      ) {
        allProfiles.set(path, {
          id: path,
          name: profile.name,
          rootDir,
        });
      }
    }
    return allProfiles;
  }

  async getSourceProfiles() {
    let sorter = (a, b) => {
      return a.name
        .toLocaleLowerCase()
        .localeCompare(b.name.toLocaleLowerCase());
    };

    let profiles = await this.getAllProfiles();

    return [...profiles.values()]
      .map(p => ({
        id: p.id,
        name: p.name,
      }))
      .sort(sorter);
  }

  _getFileObject(dir, fileName) {
    let file = dir.clone();
    file.append(fileName);

    // File resources are monolithic.  We don't make partial copies since
    // they are not expected to work alone. Return null to avoid trying to
    // copy non-existing files.
    return file.exists() ? file : null;
  }

  /**
   * Gets the source profile directory for an object representing a profile.
   *
   * @param {object} aProfile An object containing an "id".
   *   The id must be an absolute path string to the source profile directory.
   * @returns {nsIFile} The directory of the source profile
   */
  async getSourceProfileDir(aProfile) {
    let sourceProfileDir = Cc["@mozilla.org/file/local;1"].createInstance(
      Ci.nsIFile
    );
    sourceProfileDir.initWithPath(aProfile.id);

    return sourceProfileDir;
  }

  async getResources(aProfile) {
    let sourceProfileDir = await this.getSourceProfileDir(aProfile);
    if (
      !sourceProfileDir ||
      !sourceProfileDir.exists() ||
      !sourceProfileDir.isReadable()
    ) {
      return null;
    }

    // Being a startup-only migrator, we can rely on
    // MigrationUtils.profileStartup being set.
    let currentProfileDir = MigrationUtils.profileStartup.directory;

    // Surely data cannot be imported from the current profile.
    if (sourceProfileDir.equals(currentProfileDir)) {
      return null;
    }

    return this.getResourcesInternal(sourceProfileDir, currentProfileDir);
  }

  getLastUsedDate() {
    // We always pretend we're really old, so that we don't mess
    // up the determination of which browser is the most 'recent'
    // to import from.
    return Promise.resolve(new Date(0));
  }

  /**
   * An internal function specific to FirefoxProfileMigrator that gets the
   * resources from the sourceProfileDir and copies the resources into
   * currentProfileDir when the migration resources are invoked.
   *
   * @param {nsIFile} sourceProfileDir The profile we are migrating from
   * @param {nsIFile} currentProfileDir The profile we are migrating into
   * @returns {Array<object>} An array of "migration resources" objects for the
   * sourceProfileDir to migrate into the currentProfileDir
   */
  getResourcesInternal(sourceProfileDir, currentProfileDir) {
    let getFileResource = (aMigrationType, aFileNames) => {
      let files = [];
      for (let fileName of aFileNames) {
        let file = this._getFileObject(sourceProfileDir, fileName);
        if (file) {
          files.push(file);
        }
      }
      if (!files.length) {
        return null;
      }
      return {
        type: aMigrationType,
        migrate(aCallback) {
          for (let file of files) {
            file.copyTo(currentProfileDir, "");
          }
          aCallback(true);
        },
      };
    };

    let _oldRawPrefsMemoized = null;
    async function readOldPrefs() {
      if (!_oldRawPrefsMemoized) {
        let prefsPath = PathUtils.join(sourceProfileDir.path, "prefs.js");
        if (await IOUtils.exists(prefsPath)) {
          _oldRawPrefsMemoized = await IOUtils.readUTF8(prefsPath, {
            encoding: "utf-8",
          });
        }
      }

      return _oldRawPrefsMemoized;
    }

    function savePrefs() {
      // If we've used the pref service to write prefs for the new profile, it's too
      // early in startup for the service to have a profile directory, so we have to
      // manually tell it where to save the prefs file.
      let newPrefsFile = currentProfileDir.clone();
      newPrefsFile.append("prefs.js");
      Services.prefs.savePrefFile(newPrefsFile);
    }

    function configureHomepage(resetSession) {
      // We just refreshed the profile, so don't show the profile reset prompt
      // on the homepage.
      Services.prefs.setBoolPref("browser.disableResetPrompt", true);
      if (resetSession) {
        // We're resetting the user's session, not creating a new one. Set the
        // homepage_override prefs so that the browser doesn't override our
        // session with an unwanted homepage.
        let buildID = Services.appinfo.platformBuildID;
        let mstone = Services.appinfo.platformVersion;
        Services.prefs.setCharPref(
          "browser.startup.homepage_override.mstone",
          mstone
        );
        Services.prefs.setCharPref(
          "browser.startup.homepage_override.buildID",
          buildID
        );
      }
    }

    let types = MigrationUtils.resourceTypes;
    let places = getFileResource(types.HISTORY, [
      "places.sqlite",
      "places.sqlite-wal",
    ]);
    let favicons = getFileResource(types.HISTORY, [
      "favicons.sqlite",
      "favicons.sqlite-wal",
    ]);
    let cookies = getFileResource(types.COOKIES, [
      "cookies.sqlite",
      "cookies.sqlite-wal",
    ]);
    let passwords = getFileResource(types.PASSWORDS, [
      "logins.json",
      "key3.db",
      "key4.db",
    ]);
    let formData = getFileResource(types.FORMDATA, [
      "formhistory.sqlite",
      "autofill-profiles.json",
    ]);
    let bookmarksBackups = getFileResource(types.OTHERDATA, [
      lazy.PlacesBackups.profileRelativeFolderPath,
    ]);
    let dictionary = getFileResource(types.OTHERDATA, ["persdict.dat"]);

    // Determine if we want to restore the previous session or start a new one
    const NEW_SESSION = "0";
    const RESTORE_SESSION = "1";
    let resetSession = Services.env.get("MOZ_RESET_PROFILE_SESSION");
    Services.env.set("MOZ_RESET_PROFILE_SESSION", "");

    let session;
    if (resetSession === RESTORE_SESSION) {
      // We only want to restore the previous firefox session if the profile
      // refresh was triggered by the user, such as through about:support. In
      // these cases, MOZ_RESET_PROFILE_SESSION is set to restore, signaling
      // that session data migration is required.
      let sessionCheckpoints = this._getFileObject(
        sourceProfileDir,
        "sessionCheckpoints.json"
      );
      let sessionFile = this._getFileObject(
        sourceProfileDir,
        "sessionstore.jsonlz4"
      );
      if (sessionFile) {
        session = {
          type: types.SESSION,
          migrate(aCallback) {
            sessionCheckpoints.copyTo(
              currentProfileDir,
              "sessionCheckpoints.json"
            );
            let newSessionFile = currentProfileDir.clone();
            newSessionFile.append("sessionstore.jsonlz4");
            let migrationPromise = lazy.SessionMigration.migrate(
              sessionFile.path,
              newSessionFile.path
            );
            migrationPromise.then(
              function () {
                // Force the browser to one-off resume the session that we give it:
                Services.prefs.setBoolPref(
                  "browser.sessionstore.resume_session_once",
                  true
                );
                configureHomepage(true);
                savePrefs();
                aCallback(true);
              },
              function () {
                aCallback(false);
              }
            );
          },
        };
      }
    } else if (resetSession === NEW_SESSION) {
      // If this is first startup and the profile refresh was triggered via the
      // command line, such as through the stub installer, we do not restore the
      // previous session.
      configureHomepage();
      savePrefs();
    }

    // Sync/FxA related data
    let sync = {
      name: "sync", // name is used only by tests.
      type: types.OTHERDATA,
      migrate: async aCallback => {
        // Try and parse a signedInUser.json file from the source directory and
        // if we can, copy it to the new profile and set sync's username pref
        // (which acts as a de-facto flag to indicate if sync is configured)
        try {
          let oldPath = PathUtils.join(
            sourceProfileDir.path,
            "signedInUser.json"
          );
          let exists = await IOUtils.exists(oldPath);
          if (exists) {
            let data = await IOUtils.readJSON(oldPath);
            if (data && data.accountData && data.accountData.email) {
              let username = data.accountData.email;
              // copy the file itself.
              await IOUtils.copy(
                oldPath,
                PathUtils.join(currentProfileDir.path, "signedInUser.json")
              );
              // Now we need to know whether Sync is actually configured for this
              // user. The only way we know is by looking at the prefs file from
              // the old profile. We avoid trying to do a full parse of the prefs
              // file and even avoid parsing the single string value we care
              // about.
              let oldRawPrefs = await readOldPrefs();
              if (/^user_pref\("services\.sync\.username"/m.test(oldRawPrefs)) {
                // sync's configured in the source profile - ensure it is in the
                // new profile too.
                // Write it to prefs.js and flush the file.
                Services.prefs.setStringPref(
                  "services.sync.username",
                  username
                );
                savePrefs();
              }
            }
          }
        } catch (ex) {
          aCallback(false);
          return;
        }
        aCallback(true);
      },
    };

    // Telemetry related migrations.
    let times = {
      name: "times", // name is used only by tests.
      type: types.OTHERDATA,
      migrate: aCallback => {
        let file = this._getFileObject(sourceProfileDir, "times.json");
        if (file) {
          file.copyTo(currentProfileDir, "");
        }
        // And record the fact a migration (ie, a reset) happened.
        let recordMigration = async () => {
          try {
            let profileTimes = await lazy.ProfileAge(currentProfileDir.path);
            await profileTimes.recordProfileReset();
            aCallback(true);
          } catch (e) {
            aCallback(false);
          }
        };

        recordMigration();
      },
    };
    let telemetry = {
      name: "telemetry", // name is used only by tests...
      type: types.OTHERDATA,
      migrate: async aCallback => {
        let createSubDir = name => {
          let dir = currentProfileDir.clone();
          dir.append(name);
          dir.create(Ci.nsIFile.DIRECTORY_TYPE, lazy.FileUtils.PERMS_DIRECTORY);
          return dir;
        };

        // If the 'datareporting' directory exists we migrate files from it.
        let dataReportingDir = this._getFileObject(
          sourceProfileDir,
          "datareporting"
        );
        if (dataReportingDir && dataReportingDir.isDirectory()) {
          // Copy only specific files.
          let toCopy = ["state.json", "session-state.json"];

          let dest = createSubDir("datareporting");
          let enumerator = dataReportingDir.directoryEntries;
          while (enumerator.hasMoreElements()) {
            let file = enumerator.nextFile;
            if (file.isDirectory() || !toCopy.includes(file.leafName)) {
              continue;
            }
            file.copyTo(dest, "");
          }
        }

        try {
          let oldRawPrefs = await readOldPrefs();
          let writePrefs = false;
          const PREFS = ["bookmarks", "csvpasswords", "history", "passwords"];

          for (let pref of PREFS) {
            let fullPref = `browser\.migrate\.interactions\.${pref}`;
            let regex = new RegExp('^user_pref\\("' + fullPref, "m");
            if (regex.test(oldRawPrefs)) {
              Services.prefs.setBoolPref(fullPref, true);
              writePrefs = true;
            }
          }

          if (writePrefs) {
            savePrefs();
          }
        } catch (e) {
          aCallback(false);
          return;
        }

        aCallback(true);
      },
    };

    return [
      places,
      cookies,
      passwords,
      formData,
      dictionary,
      bookmarksBackups,
      session,
      sync,
      times,
      telemetry,
      favicons,
    ].filter(r => r);
  }

  get startupOnlyMigrator() {
    return true;
  }
}

/**
 * Lunera: imports bookmarks and history from another Gecko based browser
 * (Firefox, Zen, LibreWolf, Waterfox, Floorp) while Lunera is running. The
 * source profiles are read from that browser's own profiles.ini.
 */
class GeckoBrowserMigrator extends MigratorBase {
  static get displayNameL10nID() {
    return "migration-wizard-migrator-display-name-" + this.key;
  }

  static get brandImage() {
    return this.key == "mozilla-firefox"
      ? "chrome://browser/content/migration/brands/firefox.png"
      : "chrome://global/skin/icons/defaultFavicon.svg";
  }

  get _appDataDir() {
    return [];
  }

  async _baseDir() {
    try {
      let path = PathUtils.join(
        Services.dirsvc.get("AppData", Ci.nsIFile).path,
        ...this._appDataDir
      );
      return (await IOUtils.exists(PathUtils.join(path, "profiles.ini")))
        ? path
        : null;
    } catch (e) {
      return null;
    }
  }

  async getSourceProfiles() {
    let base = await this._baseDir();
    if (!base) {
      return [];
    }
    let text = await IOUtils.readUTF8(PathUtils.join(base, "profiles.ini"));
    let profiles = [];
    let cur = null;
    for (let raw of text.split(/\r?\n/)) {
      let line = raw.trim();
      if (line.startsWith("[")) {
        cur = /^\[Profile\d+\]$/i.test(line) ? {} : null;
        if (cur) {
          profiles.push(cur);
        }
        continue;
      }
      let eq = line.indexOf("=");
      if (cur && eq > 0) {
        cur[line.slice(0, eq)] = line.slice(eq + 1);
      }
    }
    let out = [];
    for (let p of profiles) {
      if (!p.Path) {
        continue;
      }
      let parts = p.Path.split(/[\\/]/).filter(Boolean);
      let dir =
        p.IsRelative == "1" ? PathUtils.join(base, ...parts) : p.Path;
      if (await IOUtils.exists(PathUtils.join(dir, "places.sqlite"))) {
        out.push({ id: dir, name: p.Name || parts[parts.length - 1] });
      }
    }
    return out;
  }

  getLastUsedDate() {
    return Promise.resolve(new Date(0));
  }

  async getResources(aProfile) {
    if (!aProfile || !aProfile.id) {
      return null;
    }
    let placesPath = PathUtils.join(aProfile.id, "places.sqlite");
    if (!(await IOUtils.exists(placesPath))) {
      return null;
    }
    let count = async query => {
      try {
        let rows = await MigrationUtils.getRowsFromDBWithoutLocks(
          placesPath,
          "Gecko places",
          query
        );
        return rows[0].getResultByIndex(0);
      } catch (e) {
        console.error(e);
        return 0;
      }
    };
    let resources = [];
    if (await count("SELECT COUNT(*) FROM moz_bookmarks WHERE type = 1")) {
      resources.push(geckoBookmarksResource(placesPath));
    }
    if (await count("SELECT COUNT(*) FROM moz_historyvisits")) {
      resources.push(geckoHistoryResource(placesPath));
    }
    return resources;
  }
}

function geckoBookmarksResource(placesPath) {
  return {
    type: MigrationUtils.resourceTypes.BOOKMARKS,
    migrate(aCallback) {
      (async () => {
        let rows = await MigrationUtils.getRowsFromDBWithoutLocks(
          placesPath,
          "Gecko bookmarks",
          `SELECT b.id, b.parent, b.type, b.title, b.guid, p.url
             FROM moz_bookmarks b LEFT JOIN moz_places p ON p.id = b.fk
             ORDER BY b.parent, b.position`
        );
        let B = lazy.PlacesUtils.bookmarks;
        let children = new Map();
        let rootIds = new Map();
        for (let r of rows) {
          let item = {
            id: r.getResultByName("id"),
            parent: r.getResultByName("parent"),
            type: r.getResultByName("type"),
            title: r.getResultByName("title") || "",
            guid: r.getResultByName("guid"),
            url: r.getResultByName("url"),
          };
          rootIds.set(item.guid, item.id);
          if (!children.has(item.parent)) {
            children.set(item.parent, []);
          }
          children.get(item.parent).push(item);
        }
        let convert = parentId => {
          let out = [];
          for (let it of children.get(parentId) || []) {
            if (it.type == 1) {
              if (it.url && /^(https?|ftp|file):/i.test(it.url)) {
                out.push({ url: it.url, title: it.title });
              }
            } else if (it.type == 2) {
              let kids = convert(it.id);
              if (kids.length) {
                out.push({
                  type: B.TYPE_FOLDER,
                  title: it.title,
                  children: kids,
                });
              }
            } else if (it.type == 3) {
              out.push({ type: B.TYPE_SEPARATOR });
            }
          }
          return out;
        };
        let targets = [
          ["toolbar_____", B.toolbarGuid],
          ["menu________", B.menuGuid],
          ["unfiled_____", B.unfiledGuid],
          ["mobile______", B.unfiledGuid],
        ];
        for (let [srcGuid, destGuid] of targets) {
          let id = rootIds.get(srcGuid);
          if (id === undefined) {
            continue;
          }
          let items = convert(id);
          if (items.length) {
            await MigrationUtils.insertManyBookmarksWrapper(items, destGuid);
          }
        }
      })().then(
        () => aCallback(true),
        e => {
          console.error(e);
          aCallback(false);
        }
      );
    },
  };
}

function geckoHistoryResource(placesPath) {
  return {
    type: MigrationUtils.resourceTypes.HISTORY,
    migrate(aCallback) {
      (async () => {
        let limit = Services.prefs.getIntPref(
          "browser.migrate.chrome.history.limit",
          2000
        );
        let maxAge =
          (Date.now() - MigrationUtils.HISTORY_MAX_AGE_IN_MILLISECONDS) * 1000;
        let rows = await MigrationUtils.getRowsFromDBWithoutLocks(
          placesPath,
          "Gecko history",
          `SELECT p.url AS url, p.title AS title, p.typed AS typed,
                  MAX(v.visit_date) AS d
             FROM moz_places p JOIN moz_historyvisits v ON v.place_id = p.id
             WHERE p.hidden = 0 AND v.visit_date > ${Math.floor(maxAge)}
             GROUP BY p.id ORDER BY d DESC LIMIT ${limit}`
        );
        let T = lazy.PlacesUtils.history.TRANSITIONS;
        let pageInfos = [];
        for (let r of rows) {
          try {
            let url = new URL(r.getResultByName("url"));
            if (!/^(https?|ftp):$/.test(url.protocol)) {
              continue;
            }
            pageInfos.push({
              url,
              title: r.getResultByName("title") || "",
              visits: [
                {
                  transition: r.getResultByName("typed") ? T.TYPED : T.LINK,
                  date: new Date(r.getResultByName("d") / 1000),
                },
              ],
            });
          } catch (e) {}
        }
        if (pageInfos.length) {
          await MigrationUtils.insertVisitsWrapper(pageInfos);
        }
      })().then(
        () => aCallback(true),
        e => {
          console.error(e);
          aCallback(false);
        }
      );
    },
  };
}

export class MozillaFirefoxMigrator extends GeckoBrowserMigrator {
  static get key() {
    return "mozilla-firefox";
  }
  get _appDataDir() {
    return ["Mozilla", "Firefox"];
  }
}

export class ZenBrowserMigrator extends GeckoBrowserMigrator {
  static get key() {
    return "zen";
  }
  get _appDataDir() {
    return ["zen"];
  }
}

export class LibreWolfMigrator extends GeckoBrowserMigrator {
  static get key() {
    return "librewolf";
  }
  get _appDataDir() {
    return ["librewolf"];
  }
}

export class WaterfoxMigrator extends GeckoBrowserMigrator {
  static get key() {
    return "waterfox";
  }
  get _appDataDir() {
    return ["Waterfox"];
  }
}

export class FloorpMigrator extends GeckoBrowserMigrator {
  static get key() {
    return "floorp";
  }
  get _appDataDir() {
    return ["Floorp"];
  }
}
