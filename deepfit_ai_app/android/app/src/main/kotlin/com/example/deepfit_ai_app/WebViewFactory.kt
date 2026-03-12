package com.example.deepfit_ai_app

import android.content.Context
import io.flutter.plugin.common.StandardMessageCodec
import io.flutter.plugin.platform.PlatformView
import io.flutter.plugin.platform.PlatformViewFactory
import android.webkit.WebView
import android.webkit.WebSettings
import android.webkit.PermissionRequest

class WebViewFactory : PlatformViewFactory(StandardMessageCodec.INSTANCE) {
    override fun create(context: Context, viewId: Int, args: Any?): PlatformView {
        return CustomWebView(context)
    }
}

class CustomWebView(context: Context) : PlatformView {
    private val webView: WebView = WebView(context)

    init {
        webView.settings.javaScriptEnabled = true
        webView.settings.mediaPlaybackRequiresUserGesture = false
        webView.settings.domStorageEnabled = true
        
        webView.webChromeClient = CustomWebChromeClient()
    }

    override fun getView(): WebView {
        return webView
    }

    override fun dispose() {}
}
