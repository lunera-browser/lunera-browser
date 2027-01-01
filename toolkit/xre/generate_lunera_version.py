# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

import re


def main(output, prefs):
    with open(prefs, encoding="utf-8") as f:
        versions = re.findall(
            r'^pref\("lunera\.version", "([0-9A-Za-z.]+)"\);', f.read(), re.M
        )
    if len(versions) != 1:
        raise Exception(f"lunera.version not found exactly once in {prefs}")
    output.write(f'#define LUNERA_VERSION "{versions[0]}"\n')
