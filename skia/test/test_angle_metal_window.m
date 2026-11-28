#import <Cocoa/Cocoa.h>
#import <QuartzCore/CAMetalLayer.h>
#import <QuartzCore/CATransaction.h>

bool angle_test_window_resize(void *window, int width, int height) {
    @autoreleasepool {
        NSWindow *native = (NSWindow *)window;
        [native setContentSize:NSMakeSize(width, height)];
        [native.contentView layoutSubtreeIfNeeded];
        CAMetalLayer *layer = (CAMetalLayer *)native.contentView.layer;
        layer.frame = native.contentView.bounds;
        NSRect backing = [native.contentView convertRectToBacking:native.contentView.bounds];
        layer.contentsScale = native.backingScaleFactor;
        layer.drawableSize = backing.size;
        [CATransaction flush];
        return native.visible && backing.size.width > 0 && backing.size.height > 0;
    }
}

void *angle_test_window_open(int width, int height, void **metal_layer) {
    @autoreleasepool {
        [NSApplication sharedApplication];
        [NSApp setActivationPolicy:NSApplicationActivationPolicyAccessory];
        NSWindow *window = [[NSWindow alloc] initWithContentRect:NSMakeRect(0, 0, width, height)
                styleMask:NSWindowStyleMaskTitled | NSWindowStyleMaskResizable
                backing:NSBackingStoreBuffered defer:NO];
        window.releasedWhenClosed = NO;
        window.title = @"Reskia ANGLE Metal smoke test";
        [window center];
        CAMetalLayer *layer = [CAMetalLayer layer];
        window.contentView.layer = layer;
        window.contentView.wantsLayer = YES;
        [window orderFrontRegardless];
        angle_test_window_resize(window, width, height);
        *metal_layer = layer;
        return window;
    }
}

void angle_test_window_close(void *window) {
    @autoreleasepool {
        NSWindow *native = (NSWindow *)window;
        [native close];
        [native release];
    }
}
