
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class GoogleQiblaScreen extends StatefulWidget {
  const GoogleQiblaScreen({super.key});

  @override
  State<GoogleQiblaScreen> createState() => _GoogleQiblaScreenState();
}

class _GoogleQiblaScreenState extends State<GoogleQiblaScreen> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(
        Uri.parse('https://qiblafinder.withgoogle.com/'),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Google Qibla Finder'),
        centerTitle: true,
      ),
      body: WebViewWidget(controller: _controller),
    );
  }
}