package com.example.deepfit_ai_app

import android.webkit.PermissionRequest
import android.webkit.WebChromeClient
import android.webkit.WebView

class CustomWebChromeClient : WebChromeClient() {
    override fun onPermissionRequest(request: PermissionRequest) {
        request.grant(request.resources)
    }
}
