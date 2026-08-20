import SwiftUI
import WebKit

#if os(iOS)
typealias NativeViewRepresentable = UIViewRepresentable
#else
typealias NativeViewRepresentable = NSViewRepresentable
#endif

struct APNGView: NativeViewRepresentable {
    let imageName: String

    func makeUIView(context: Context) -> WKWebView { makeWebView() }
    func updateUIView(_ uiView: WKWebView, context: Context) { loadAPNG(in: uiView) }

    func makeNSView(context: Context) -> WKWebView { makeWebView() }
    func updateNSView(_ nsView: WKWebView, context: Context) { loadAPNG(in: nsView) }

    private func makeWebView() -> WKWebView {
        let webView = WKWebView()
        #if os(iOS)
        webView.isOpaque = false
        webView.backgroundColor = .clear
        webView.scrollView.isScrollEnabled = false
        #else
        webView.setValue(false, forKey: "drawsBackground")
        #endif
        return webView
    }

    private func loadAPNG(in webView: WKWebView) {
        guard let url = Bundle.main.url(forResource: imageName, withExtension: "png") ??
                            Bundle.main.url(forResource: imageName, withExtension: "apng") else {
            return
        }

        let html = """
        <!DOCTYPE html>
        <html>
        <head>
            <style>
                * { margin: 0; padding: 0; }
                body {
                    background: transparent;
                    display: flex;
                    justify-content: center;
                    align-items: center;
                    height: 100vh;
                    overflow: hidden;
                }
                img {
                    width: 100%;
                    height: 100%;
                    object-fit: contain;
                    image-rendering: pixelated;
                }
            </style>
        </head>
        <body>
            <img src="\(url.absoluteString)" />
        </body>
        </html>
        """
        webView.loadHTMLString(html, baseURL: url)
    }
}
