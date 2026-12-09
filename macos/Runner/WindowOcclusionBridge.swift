import Cocoa
import FlutterMacOS

/// Tells Dart whether a MAIN window is actually on screen, so the app can keep
/// animating beside the app the operator is working in and still go quiet the
/// moment it is covered (`MainWindowOcclusion` in
/// lib/app/main_window_occlusion.dart, read by `ForegroundTickerGate`).
///
/// The engine cannot answer this. Its lifecycle state comes from
/// `NSApplication.occlusionState`, which is visible while ANY window of the app
/// is — and the HUDs (focus pill, recording toolbar, mini player) float above
/// everything precisely so they stay visible. With one of them up, a fully
/// covered main window still reads as `inactive`, frames stay enabled, and
/// whatever keeps animating in it rasterizes into a surface nobody presents.
/// `NSWindow.occlusionState` is the per-window fact: it is false when the
/// window is covered, minimized, ordered out, on another Space or behind a
/// locked or sleeping display.
final class WindowOcclusionBridge {
  static let shared = WindowOcclusionBridge()

  /// Swift twins of `isMainWindowTitle` in lib/app/window_chrome.dart. The
  /// windowing layer creates windows untitled, so the title is the only
  /// identity both sides can match on.
  private static let mainWindowTitles: Set<String> = [
    "Control Center",
    "Control Center setup",
    "Control Center startup error",
  ]

  private var channel: FlutterMethodChannel?
  private var observers: [NSObjectProtocol] = []
  private var lastReported: Bool?

  private init() {}

  /// Main thread only; repeat calls are no-ops.
  func attach(messenger: FlutterBinaryMessenger) {
    dispatchPrecondition(condition: .onQueue(.main))
    guard channel == nil else { return }
    let channel = FlutterMethodChannel(
      name: "com.controlcenter/window_occlusion",
      binaryMessenger: messenger
    )
    channel.setMethodCallHandler { [weak self] call, result in
      switch call.method {
      case "mainWindowVisible":
        // A fresh read, not the last report: a window is titled after it is
        // created, so a change that arrived while it was still untitled was
        // not counted. Dart asks again whenever the answer starts to matter.
        let visible = self?.mainWindowVisible(excluding: nil) ?? false
        self?.lastReported = visible
        result(visible)
      default:
        result(FlutterMethodNotImplemented)
      }
    }
    self.channel = channel

    let center = NotificationCenter.default
    observers.append(
      center.addObserver(
        forName: NSWindow.didChangeOcclusionStateNotification, object: nil, queue: .main
      ) { [weak self] _ in
        self?.report(excluding: nil)
      })
    // A closing window is still listed, and may still read as visible, while
    // its own notification is being delivered.
    observers.append(
      center.addObserver(
        forName: NSWindow.willCloseNotification, object: nil, queue: .main
      ) { [weak self] notification in
        self?.report(excluding: notification.object as? NSWindow)
      })
  }

  private func mainWindowVisible(excluding closing: NSWindow?) -> Bool {
    NSApplication.shared.windows.contains { window in
      window !== closing
        && Self.mainWindowTitles.contains(window.title)
        && window.occlusionState.contains(.visible)
    }
  }

  private func report(excluding closing: NSWindow?) {
    let visible = mainWindowVisible(excluding: closing)
    guard visible != lastReported else { return }
    lastReported = visible
    channel?.invokeMethod("mainWindowVisibleChanged", arguments: visible)
  }
}
