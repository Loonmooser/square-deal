// Square Deal iPhone app: a full-screen web view that runs the game bundled
// inside the app (Web/), so it works offline and needs nothing from the internet.
import UIKit
import WebKit
import AVFoundation

@main
final class AppDelegate: UIResponder, UIApplicationDelegate {
    var window: UIWindow?

    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        // Game sound mixes with other audio and follows the ring/silent switch.
        try? AVAudioSession.sharedInstance().setCategory(.ambient)
        try? AVAudioSession.sharedInstance().setActive(true)
        window = UIWindow(frame: UIScreen.main.bounds)
        window?.rootViewController = GameViewController()
        window?.makeKeyAndVisible()
        return true
    }
}

/// Serves the bundled game files at squaredeal://app/… so the page gets a stable
/// origin (its saved games and settings persist between launches).
final class BundleSchemeHandler: NSObject, WKURLSchemeHandler {
    static let scheme = "squaredeal"
    private let root: URL

    init(root: URL) { self.root = root.standardizedFileURL }

    func webView(_ webView: WKWebView, start task: WKURLSchemeTask) {
        guard let url = task.request.url else { return }
        var path = url.path
        if path.isEmpty || path == "/" { path = "/index.html" }
        let file = root.appendingPathComponent(String(path.dropFirst())).standardizedFileURL
        guard file.path.hasPrefix(root.path), let data = try? Data(contentsOf: file) else {
            task.didFailWithError(URLError(.fileDoesNotExist))
            return
        }
        let types = ["html": "text/html; charset=utf-8", "js": "text/javascript", "css": "text/css",
                     "png": "image/png", "json": "application/json", "webmanifest": "application/manifest+json"]
        let type = types[file.pathExtension.lowercased()] ?? "application/octet-stream"
        let response = HTTPURLResponse(url: url, statusCode: 200, httpVersion: "HTTP/1.1",
                                       headerFields: ["Content-Type": type, "Content-Length": "\(data.count)"])!
        task.didReceive(response)
        task.didReceive(data)
        task.didFinish()
    }

    func webView(_ webView: WKWebView, stop task: WKURLSchemeTask) {}
}

/// Avoids a retain cycle between the web view and its message handlers.
final class WeakHandler: NSObject, WKScriptMessageHandler {
    weak var target: WKScriptMessageHandler?
    init(_ target: WKScriptMessageHandler) { self.target = target }
    func userContentController(_ c: WKUserContentController, didReceive message: WKScriptMessage) {
        target?.userContentController(c, didReceive: message)
    }
}

final class GameViewController: UIViewController, WKNavigationDelegate, WKScriptMessageHandler {
    private var webView: WKWebView!
    private let light = UIImpactFeedbackGenerator(style: .light)
    private let medium = UIImpactFeedbackGenerator(style: .medium)
    private let background = UIColor(red: 0.024, green: 0.102, blue: 0.169, alpha: 1)

    override var preferredStatusBarStyle: UIStatusBarStyle { .lightContent }
    override var prefersHomeIndicatorAutoHidden: Bool { true }
    override var preferredScreenEdgesDeferringSystemGestures: UIRectEdge { .bottom }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = background

        let config = WKWebViewConfiguration()
        config.allowsInlineMediaPlayback = true
        config.mediaTypesRequiringUserActionForPlayback = []
        config.websiteDataStore = .default()
        let webRoot = Bundle.main.url(forResource: "Web", withExtension: nil)!
        config.setURLSchemeHandler(BundleSchemeHandler(root: webRoot), forURLScheme: BundleSchemeHandler.scheme)
        // A built-in parent PIN, if this build has one: Web/preset.json holds only its hashes.
        if let data = try? Data(contentsOf: webRoot.appendingPathComponent("preset.json")),
           let json = String(data: data, encoding: .utf8),
           (try? JSONSerialization.jsonObject(with: data)) is [String: Any] {
            config.userContentController.addUserScript(WKUserScript(
                source: "window.SD_PRESET = \(json);", injectionTime: .atDocumentStart, forMainFrameOnly: true))
        }
        config.userContentController.add(WeakHandler(self), name: "haptic")
        config.userContentController.add(WeakHandler(self), name: "open")

        webView = WKWebView(frame: view.bounds, configuration: config)
        webView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        webView.isOpaque = false
        webView.backgroundColor = background
        webView.scrollView.backgroundColor = background
        webView.scrollView.isScrollEnabled = false
        webView.scrollView.bounces = false
        webView.scrollView.contentInsetAdjustmentBehavior = .never
        webView.allowsLinkPreview = false
        webView.navigationDelegate = self
        view.addSubview(webView)

        light.prepare(); medium.prepare()
        webView.load(URLRequest(url: URL(string: "\(BundleSchemeHandler.scheme)://app/index.html")!))
    }

    // Messages from the game: haptic taps, and links that belong in another app (Messages).
    func userContentController(_ c: WKUserContentController, didReceive message: WKScriptMessage) {
        switch message.name {
        case "haptic":
            let ms = (message.body as? NSNumber)?.intValue ?? 10
            (ms >= 20 ? medium : light).impactOccurred()
        case "open":
            if let s = message.body as? String, let url = URL(string: s) { openOutside(url) }
        default: break
        }
    }

    // Anything that isn't the bundled game (web links, sms:) opens in its own app.
    func webView(_ webView: WKWebView, decidePolicyFor action: WKNavigationAction,
                 decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
        guard let url = action.request.url else { return decisionHandler(.cancel) }
        if url.scheme == BundleSchemeHandler.scheme || url.scheme == "about" { return decisionHandler(.allow) }
        openOutside(url)
        decisionHandler(.cancel)
    }

    // If iOS ever drops the web content in the background, reload the game (it resumes from its save).
    func webViewWebContentProcessDidTerminate(_ webView: WKWebView) { webView.reload() }

    private func openOutside(_ url: URL) {
        guard ["sms", "http", "https", "mailto", "tel"].contains(url.scheme?.lowercased() ?? "") else { return }
        UIApplication.shared.open(url)
    }
}
