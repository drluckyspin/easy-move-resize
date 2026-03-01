import Cocoa
import SwiftUI

final class OnboardingWindowController: NSWindowController {

    convenience init(onOpenSettings: @escaping () -> Void, onQuit: @escaping () -> Void, debugText: String?) {
        let hostingController = NSHostingController(
            rootView: OnboardingView(
                onOpenSettings: onOpenSettings,
                onQuit: onQuit,
                debugText: debugText
            )
        )

        let window = NSWindow(
            contentRect: NSRect(x: 0, y: 0, width: 420, height: 480),
            styleMask: [.titled],
            backing: .buffered,
            defer: false
        )
        window.titlebarAppearsTransparent = true
        window.titleVisibility = .hidden
        window.isMovableByWindowBackground = true
        window.contentViewController = hostingController
        window.center()

        self.init(window: window)
    }

    func showWindow() {
        window?.center()
        window?.makeKeyAndOrderFront(nil)
        NSApp.activate(ignoringOtherApps: true)
    }
}
