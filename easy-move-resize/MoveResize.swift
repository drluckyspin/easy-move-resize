import Cocoa

enum ResizeDirectionX {
    case left, right, noX
}

enum ResizeDirectionY {
    case top, bottom, noY
}

struct ResizeSection {
    var x: ResizeDirectionX = .noX
    var y: ResizeDirectionY = .noY
}

final class MoveResize {
    static let shared = MoveResize()
    private init() {}

    var eventTap: CFMachPort?
    var runLoopSource: CFRunLoopSource?
    var resizeSection = ResizeSection()
    var tracking: Int = 0
    var wndPosition: CGPoint = .zero
    var wndSize: CGSize = .zero
    var window: AXUIElement?
}
