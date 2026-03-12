import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';
import 'package:permission_handler/permission_handler.dart';

void main() {
  runApp(const DeepFitAIApp());
}

class DeepFitAIApp extends StatelessWidget {
  const DeepFitAIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DeepFit AI',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const WebViewScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class WebViewScreen extends StatefulWidget {
  const WebViewScreen({super.key});

  @override
  State<WebViewScreen> createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen> {
  late final WebViewController controller;
  bool _permissionsGranted = false;
  bool _webViewReady = false;
  static const String _appUrl = 'https://afridpasha1983-deepfit-ai.hf.space/';

  @override
  void initState() {
    super.initState();
    _initializeWebView();
  }

  Future<void> _initializeWebView() async {
    final bool granted = await _ensureCameraAndMicrophonePermissions();
    if (!mounted) return;

    setState(() {
      _permissionsGranted = granted;
    });
    
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {},
          onPageStarted: (String url) {},
          onPageFinished: (String url) {},
          onWebResourceError: (WebResourceError error) {},
        ),
      );
    
    if (controller.platform is AndroidWebViewController) {
      final AndroidWebViewController androidController =
          controller.platform as AndroidWebViewController;
      androidController.setMediaPlaybackRequiresUserGesture(false);
      await androidController.setOnPlatformPermissionRequest((request) async {
        final bool granted = await _ensureCameraAndMicrophonePermissions();
        if (granted) {
          await request.grant();
        } else {
          await request.deny();
        }
      });
    }

    controller.loadRequest(Uri.parse(_appUrl));

    if (!mounted) return;
    setState(() {
      _webViewReady = true;
    });
  }

  Future<void> _requestPermissions() async {
    final granted = await _ensureCameraAndMicrophonePermissions();
    
    setState(() {
      _permissionsGranted = granted;
    });
  }

  Future<bool> _ensureCameraAndMicrophonePermissions() async {
    PermissionStatus cameraStatus = await Permission.camera.status;
    PermissionStatus micStatus = await Permission.microphone.status;

    if (!cameraStatus.isGranted) {
      cameraStatus = await Permission.camera.request();
    }
    if (!micStatus.isGranted) {
      micStatus = await Permission.microphone.request();
    }

    return cameraStatus.isGranted && micStatus.isGranted;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: _permissionsGranted
            ? (_webViewReady
                ? WebViewWidget(controller: controller)
                : const Center(child: CircularProgressIndicator()))
            : Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('Camera and microphone permissions are required.'),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: _requestPermissions,
                      child: const Text('Grant Permissions'),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
