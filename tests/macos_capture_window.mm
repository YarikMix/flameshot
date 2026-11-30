// SPDX-License-Identifier: GPL-3.0-or-later
// Run on macOS with the Cocoa Qt platform plugin (no screen capture required).
#include "core/maccapturewindow.h"
#include <QApplication>
#include <QWidget>
#import <AppKit/AppKit.h>
#include <cstdio>

int main(int argc, char** argv)
{
    QApplication app(argc, argv);
    QWidget overlay(nullptr,
                    Qt::Tool | Qt::FramelessWindowHint |
                      Qt::WindowStaysOnTopHint);
    overlay.show();
    configureMacCaptureWindow(&overlay);
    app.processEvents();
    NSWindow* window = reinterpret_cast<NSView*>(overlay.winId()).window;
    const auto unwantedStyles =
      NSWindowStyleMaskResizable | NSWindowStyleMaskFullScreen;
    if (window == nil || window.movable || window.ignoresMouseEvents ||
        (window.styleMask & unwantedStyles) != 0) {
        std::fputs("Capture edges must accept input without moving, resizing "
                   "or entering fullscreen\n",
                   stderr);
        return 1;
    }
    return 0;
}
