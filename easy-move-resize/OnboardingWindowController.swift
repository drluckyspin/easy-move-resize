import Cocoa
import SwiftUI

final class OnboardingWindowController: NSWindowController {

    convenience init(onOpenSettings: @escaping () -> Void, onQuit: @escaping () -> Void) {
        let hostingView = NSHostingView(
            rootView: OnboardingView(
                onOpenSettings: onOpenSettings,
                onQuit: onQuit
            )
        )

        let window = NSWindow(
            contentRect: NSRect(x: 0, y: 0, width: 420, height: 480),
            styleMask: [.titled, .fullSizeContentView],
            backing: .buffered,
            defer: false
        )
        window.titlebarAppearsTransparent = true
        window.titleVisibility = .hidden
        window.isMovableByWindowBackground = true
        window.contentView = hostingView
        window.center()

        self.init(window: window)
    }

    func showWindow() {
        window?.makeKeyAndOrderFront(nil)
        NSApp.activate(ignoringOtherApps: true)
    }
}
