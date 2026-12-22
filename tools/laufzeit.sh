#!/bin/bash
# Neuester iOS-Simulator, den das gewaehlte Xcode bedienen kann.
xcrun simctl list runtimes -j | SDK=$(xcrun --sdk iphonesimulator --show-sdk-version) python3 -c "
import json,os,sys
z=lambda v:[int(x) for x in v.split('.')[:2]]
r=[x for x in json.load(sys.stdin)['runtimes'] if x['isAvailable'] and x['platform']=='iOS' and z(x['version'])<=z(os.environ['SDK'])]
if r: print(max(r,key=lambda x:[int(v) for v in x['version'].split('.')])['identifier'])"
