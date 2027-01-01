// Virtueller Retina-Bildschirm (1680x1050 Punkte, 2x) als Hauptbildschirm, solange der Prozess laeuft.
#import <CoreGraphics/CoreGraphics.h>
#import <Foundation/Foundation.h>
@interface CGVirtualDisplayDescriptor : NSObject
@property(retain) dispatch_queue_t queue;
@property(retain) NSString *name;
@property unsigned int maxPixelsWide, maxPixelsHigh, productID, vendorID, serialNum;
@property CGSize sizeInMillimeters;
@end
@interface CGVirtualDisplayMode : NSObject
- (instancetype)initWithWidth:(unsigned int)w height:(unsigned int)h refreshRate:(double)r;
@end
@interface CGVirtualDisplaySettings : NSObject
@property(retain) NSArray *modes;
@property unsigned int hiDPI;
@end
@interface CGVirtualDisplay : NSObject
- (instancetype)initWithDescriptor:(CGVirtualDisplayDescriptor *)d;
- (BOOL)applySettings:(CGVirtualDisplaySettings *)s;
@property(readonly) unsigned int displayID;
@end
int main(void) {
  @autoreleasepool {
    CGVirtualDisplayDescriptor *d = [NSClassFromString(@"CGVirtualDisplayDescriptor") new];
    d.queue = dispatch_get_main_queue();
    d.name = @"Lunera";
    d.maxPixelsWide = 3360; d.maxPixelsHigh = 2100;
    d.sizeInMillimeters = CGSizeMake(340, 212);
    d.productID = 0x1234; d.vendorID = 0x3456; d.serialNum = 1;
    CGVirtualDisplay *v = [[NSClassFromString(@"CGVirtualDisplay") alloc] initWithDescriptor:d];
    CGVirtualDisplaySettings *s = [NSClassFromString(@"CGVirtualDisplaySettings") new];
    s.hiDPI = 1;
    s.modes = @[ [[NSClassFromString(@"CGVirtualDisplayMode") alloc] initWithWidth:1680 height:1050 refreshRate:60] ];
    BOOL ok = v && [v applySettings:s];
    printf("virtuell: %d, Kennung %u\n", ok, v.displayID);
    if (!ok) return 1;
    sleep(2);
    CGDirectDisplayID old = CGMainDisplayID();
    if (old != v.displayID) {
      CGDisplayConfigRef c;
      CGBeginDisplayConfiguration(&c);
      CGConfigureDisplayOrigin(c, v.displayID, 0, 0);
      CGConfigureDisplayOrigin(c, old, 1680, 0);
      printf("Hauptbildschirm: %d\n", CGCompleteDisplayConfiguration(c, kCGConfigureForSession));
    }
    CGDisplayModeRef m = CGDisplayCopyDisplayMode(v.displayID);
    printf("Modus %zux%zu Punkte, %zux%zu Pixel, Haupt %d\n", CGDisplayModeGetWidth(m), CGDisplayModeGetHeight(m),
           CGDisplayModeGetPixelWidth(m), CGDisplayModeGetPixelHeight(m), CGMainDisplayID() == v.displayID);
    fflush(stdout);
    [[NSRunLoop mainRunLoop] addTimer:[NSTimer timerWithTimeInterval:3600 repeats:YES block:^(NSTimer *t) {}] forMode:NSDefaultRunLoopMode];
    [[NSRunLoop mainRunLoop] run];
  }
}
