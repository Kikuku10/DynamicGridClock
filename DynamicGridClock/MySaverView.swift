import ScreenSaver
import SwiftUI

class MySaverView: ScreenSaverView {
    private var hostingView: NSHostingView<ClockGridView>?

    override init?(frame: NSRect, isPreview: Bool) {
        super.init(frame: frame, isPreview: isPreview)
        self.animationTimeInterval = 1.0
        setupHostingView()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupHostingView()
    }

    private func setupHostingView() {
        let rootView = ClockGridView(date: Date())
        let hostingView = NSHostingView(rootView: rootView)
        hostingView.frame = self.bounds
        hostingView.autoresizingMask = [.width, .height]
        self.addSubview(hostingView)
        self.hostingView = hostingView
    }

    override func animateOneFrame() {
        // 每一秒通过改变 Date 来触发 SwiftUI 重绘
        hostingView?.rootView = ClockGridView(date: Date())
    }

    // --- 配置面板逻辑 ---
    
    override var hasConfigureSheet: Bool { return true }

    override var configureSheet: NSWindow? {
        let configView = ConfigureView {
            // 点击“好”时关闭面板
            if let window = NSApp.keyWindow, let sheetParent = window.sheetParent {
                sheetParent.endSheet(window)
            }
        }
        let controller = NSHostingController(rootView: configView)
        let window = NSWindow(contentViewController: controller)
        return window
    }
}
