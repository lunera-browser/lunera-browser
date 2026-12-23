#!/bin/bash
# Ein iPad mit 11 Zoll, sonst irgendeines, das dieses Xcode simulieren kann.
xcrun simctl list devicetypes -j | python3 -c "
import json,sys
t=[x for x in json.load(sys.stdin)['devicetypes'] if x.get('productFamily')=='iPad' or x['name'].startswith('iPad')]
w=[x for x in t if x['name'].startswith('iPad Air 11')] or [x for x in t if '11' in x['name']] or t
if w: print(w[-1]['identifier'])"
