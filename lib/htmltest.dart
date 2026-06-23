import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class HtmlViewScreen extends StatefulWidget {
  @override
  _HtmlViewScreenState createState() => _HtmlViewScreenState();
}

class _HtmlViewScreenState extends State<HtmlViewScreen> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller =
        WebViewController()
          ..setJavaScriptMode(
            JavaScriptMode.unrestricted,
          ) // JS থাকলে চালু থাকবে
          ..loadRequest(
            Uri.parse(
              "https://stemrn.softvencealpha.com/media/category_contents/new_efFaOfZ.html",
            ),
          );
    ;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('My HTML File')),
      body: WebViewWidget(controller: _controller),
    );
  }
}
