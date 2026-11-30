// SPDX-License-Identifier: GPL-3.0-or-later
#include "maccapturewindow.h"
#include <QWidget>
#import <AppKit/AppKit.h>

void configureMacCaptureWindow(QWidget* widget)
{
    NSWindow* window = reinterpret_cast<NSView*>(widget->winId()).window;
    // Qt::Tool panels are resizable even when frameless. Let edge drags reach Qt.
    window.styleMask &= ~NSWindowStyleMaskResizable;
    window.movable = NO;
    // Above the menu bar, its status items and the Dock, but below pop-up menus.
    window.level = NSMainMenuWindowLevel + 2;
}
