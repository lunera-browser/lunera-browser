import CryptoKit
import Foundation
import WebKit

enum BlockRules {
  static let ads = """
  doubleclick.net googlesyndication.com googleadservices.com adservice.google.com adservice.google.de 2mdn.net \
  googletagservices.com amazon-adsystem.com adnxs.com adnxs-simple.com adsrvr.org adform.net adformdsp.net \
  criteo.com criteo.net taboola.com taboolasyndication.com outbrain.com outbrainimg.com rubiconproject.com \
  pubmatic.com openx.net openx.com casalemedia.com indexww.com smartadserver.com sascdn.com teads.tv \
  media.net yieldlab.net yieldlove.com yieldlove-ad-serving.net yieldmo.com sharethrough.com triplelift.com 3lift.com \
  sovrn.com lijit.com gumgum.com 33across.com contextweb.com pulsepoint.com bidswitch.net \
  advertising.com adtechus.com adtech.de adition.com adfarm1.adition.com ad-score.com adscale.de adspirit.de \
  stroeerdigitalgroup.de stroeerdigital.de stroeermediabrands.de ioam.de emetriq.de theadex.com \
  ligatus.com plista.com seedtag.com nativendo.de traffective.com ads.yahoo.com ad.yieldmanager.com \
  mgid.com revcontent.com zemanta.com adroll.com ads.linkedin.com ads-twitter.com ads.pinterest.com \
  ads.tiktok.com an.facebook.com moatads.com serving-sys.com sizmek.com flashtalking.com innovid.com \
  adsafeprotected.com doubleverify.com adloox.com inmobi.com applovin.com unityads.unity3d.com vungle.com \
  adcolony.com chartboost.com mopub.com smaato.net popads.net popcash.net propellerads.com exoclick.com \
  exosrv.com juicyads.com trafficjunky.net adsterra.com hilltopads.net clickadu.com onclickads.net \
  buysellads.com carbonads.com carbonads.net ezoic.net ezojs.com adthrive.com mediavine.com snigelweb.com \
  freewheel.tv fwmrm.net spotxchange.com spotx.tv springserve.com tremorhub.com loopme.me \
  improvedigital.com 360yield.com justpremium.com connatix.com undertone.com adkernel.com admixer.net \
  between.digital adriver.ru adfox.ru yandexadexchange.net awin1.com zanox.com tradedoubler.com
  """.split(whereSeparator: \.isWhitespace).map(String.init)

  static let trackers = """
  google-analytics.com googletagmanager.com analytics.google.com scorecardresearch.com quantserve.com quantcount.com \
  hotjar.com hotjar.io mouseflow.com fullstory.com smartlook.com luckyorange.com crazyegg.com clarity.ms \
  mixpanel.com amplitude.com segment.com segment.io heapanalytics.com chartbeat.com chartbeat.net parsely.com \
  newrelic.com nr-data.net optimizely.com omtrdc.net demdex.net everesttech.net 2o7.net adobedtm.com \
  bluekai.com krxd.net exelator.com agkn.com rlcdn.com liveramp.com crwdcntrl.net eyeota.net tapad.com \
  id5-sync.com intentiq.com zeotap.com bounceexchange.com permutive.com permutive.app lotame.com \
  webtrekk.net wt-eu02.net etracker.com etracker.de econda-monitor.de atinternet.com xiti.com matomo.cloud \
  statcounter.com histats.com mc.yandex.ru top.mail.ru addthis.com addthisedge.com sharethis.com \
  px.ads.linkedin.com snap.licdn.com analytics.tiktok.com analytics.twitter.com ct.pinterest.com tr.snapchat.com \
  sc-static.net appsflyer.com adjust.com kochava.com branch.io app-measurement.com \
  bat.bing.com tealiumiq.com tiqcdn.com kameleoon.eu dynamicyield.com inspectlet.com sessioncam.com \
  contentsquare.net clicktale.net woopra.com kissmetrics.com gosquared.com mxpnl.com braze.com \
  nielsen.com imrworldwide.com comscore.com cxense.com cxpublic.com
  """.split(whereSeparator: \.isWhitespace).map(String.init)

  static let adSelectors = [
    "ins.adsbygoogle", ".adsbygoogle", "[id^='google_ads_iframe']", "[id^='div-gpt-ad']", "[data-google-query-id]",
    "amp-ad", "amp-embed[type='taboola']", "[id^='taboola-']", ".trc_related_container", ".OUTBRAIN", "[data-ad-slot]",
    "iframe[src*='doubleclick.net']", "iframe[src*='googlesyndication.com']",
  ]

  static func cleanHost(_ host: String?) -> String? {
    guard var h = host?.lowercased() else { return nil }
    if h.hasPrefix("www.") { h = String(h.dropFirst(4)) }
    let ok = !h.isEmpty && h.unicodeScalars.allSatisfy { ("a"..."z").contains($0) || ("0"..."9").contains($0) || $0 == "." || $0 == "-" }
    return ok ? h : nil
  }

  private static func escape(_ s: String) -> String {
    s.replacingOccurrences(of: ".", with: "\\.")
  }

  private static func block(_ entry: String) -> [String: Any] {
    let parts = entry.split(separator: "/", maxSplits: 1).map(String.init)
    let tail = parts.count > 1 ? "/" + escape(parts[1]) : "[/:]"
    return [
      "trigger": ["url-filter": "^[a-z]+://([^/]+\\.)?" + escape(parts[0]) + tail, "load-type": ["third-party"]] as [String: Any],
      "action": ["type": "block"],
    ]
  }

  static func json(ads withAds: Bool, trackers withTrackers: Bool, allowed: [String]) -> String? {
    var rules: [[String: Any]] = []
    if withAds {
      rules += ads.map(block)
      rules.append(["trigger": ["url-filter": ".*"], "action": ["type": "css-display-none", "selector": adSelectors.joined(separator: ", ")]])
    }
    if withTrackers {
      rules += trackers.map(block)
      rules.append([
        "trigger": ["url-filter": "^https?://connect\\.facebook\\.net/.*/fbevents\\.js", "load-type": ["third-party"]] as [String: Any],
        "action": ["type": "block"],
      ])
      rules.append([
        "trigger": ["url-filter": "^https?://www\\.facebook\\.com/tr", "load-type": ["third-party"]] as [String: Any],
        "action": ["type": "block"],
      ])
    }
    guard !rules.isEmpty else { return nil }
    let hosts = allowed.compactMap(cleanHost)
    if !hosts.isEmpty {
      rules.append([
        "trigger": ["url-filter": ".*", "if-domain": hosts.map { "*" + $0 }] as [String: Any],
        "action": ["type": "ignore-previous-rules"],
      ])
    }
    guard let data = try? JSONSerialization.data(withJSONObject: rules, options: .sortedKeys) else { return nil }
    return String(data: data, encoding: .utf8)
  }
}

@MainActor
final class Blocker: ObservableObject {
  @Published private(set) var failed = false
  private(set) var list: WKContentRuleList?
  private var ready = false
  private var late = false
  private var waiting: [() -> Void] = []
  private var generation = 0

  func whenReady(_ run: @escaping () -> Void) {
    if ready || late { return run() }
    waiting.append(run)
    guard waiting.count == 1 else { return }
    // Haengt der Aufbau der Regeln, laedt die Seite trotzdem.
    Task { @MainActor [weak self] in
      try? await Task.sleep(nanoseconds: 2_000_000_000)
      guard let self, !self.ready else { return }
      self.late = true
      Marks.add("Blocker zu spaet")
      self.release()
    }
  }

  private func release() {
    let run = waiting
    waiting = []
    run.forEach { $0() }
  }

  func rebuild(_ s: Settings, done: @escaping () -> Void) {
    generation += 1
    let mine = generation
    guard let json = BlockRules.json(ads: s.blockAds, trackers: s.blockTrackers, allowed: s.allowedHosts) else {
      finish(nil, failed: false, done)
      return
    }
    let id = "lunera-" + SHA256.hash(data: Data(json.utf8)).prefix(8).map { String(format: "%02x", $0) }.joined()
    WKContentRuleListStore.default().lookUpContentRuleList(forIdentifier: id) { [weak self] list, _ in
      MainActor.assumeIsolated {
        guard let self, self.generation == mine else { return }
        if let list {
          Marks.add("Blocker aus Speicher")
          self.finish(list, failed: false, done)
        } else {
          self.compile(id, json, mine, done)
        }
      }
    }
  }

  private func compile(_ id: String, _ json: String, _ mine: Int, _ done: @escaping () -> Void) {
    WKContentRuleListStore.default().compileContentRuleList(forIdentifier: id, encodedContentRuleList: json) { [weak self] list, error in
      MainActor.assumeIsolated {
        guard let self, self.generation == mine else { return }
        if let error { NSLog("Werbeblocker: %@", String(describing: error)) }
        Marks.add("Blocker gebaut")
        self.finish(list ?? self.list, failed: list == nil, done)
        if list != nil { self.removeOld(keep: id) }
      }
    }
  }

  private func removeOld(keep id: String) {
    WKContentRuleListStore.default().getAvailableContentRuleListIdentifiers { ids in
      MainActor.assumeIsolated {
        for old in ids ?? [] where old != id && old.hasPrefix("lunera") {
          WKContentRuleListStore.default().removeContentRuleList(forIdentifier: old) { _ in }
        }
      }
    }
  }

  private func finish(_ list: WKContentRuleList?, failed: Bool, _ done: () -> Void) {
    self.list = list
    self.failed = failed
    done()
    ready = true
    release()
  }

  // spare: Diese Seite ist ausgenommen, sie laedt ohne Regeln.
  func attach(to c: WKUserContentController, spare: Bool = false) {
    c.removeAllContentRuleLists()
    if !spare, let list { c.add(list) }
  }
}
