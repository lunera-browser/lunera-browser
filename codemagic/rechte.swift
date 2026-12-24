import ApplicationServices
import CoreGraphics
import Foundation
let ziel = NSAppleEventDescriptor(bundleIdentifier: "com.apple.systemevents")
let ae = AEDeterminePermissionToAutomateTarget(ziel.aeDesc, typeWildCard, typeWildCard, false)
print("bildschirm=\(CGPreflightScreenCaptureAccess() ? 1 : 0) bedienung=\(AXIsProcessTrusted() ? 1 : 0) steuern=\(ae == 0 ? 1 : 0) (\(ae))")
