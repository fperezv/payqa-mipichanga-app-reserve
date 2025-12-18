import 'package:flutter/material.dart';
import 'package:mi_pichanga/app/ui/dialog/dialog_helper.dart';
import 'package:mi_pichanga/app/ui/view/main/main_page.dart';
import 'package:mi_pichanga/app/utils/api_constants.dart';
import 'package:mi_pichanga/app/utils/colors.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebViewPayPage extends StatefulWidget {
  String url;

  WebViewPayPage({this.url});

  static Route<dynamic> route(String url) => MaterialPageRoute(
      builder: (context) => WebViewPayPage(url: url), fullscreenDialog: true, settings: RouteSettings(name: "WebViewPayPage"));

  @override
  _WebViewPayPageState createState() => _WebViewPayPageState();
}

class _WebViewPayPageState extends State<WebViewPayPage> {
  String cancel = ApiConstants.url_base + "pay/action/cancel";
  String complete = ApiConstants.url_base + "pay/action/complete";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBarPayment(context),
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: WebView(
          initialUrl: widget.url,
          javascriptMode: JavascriptMode.unrestricted,
          onWebViewCreated: (WebViewController webViewController) {
            DialogHelper.loading(context);
          },
          onPageStarted: (url) {
            if (url == widget.url) {
            } else if (url == cancel) {
              Navigator.pop(context, false);
            } else if (url == complete) {
              Navigator.pushAndRemoveUntil(
                  context, MainPage.route(1), (route) => false);
            }
          },
          onPageFinished: (url) {
            Navigator.pop(context);
          },
        ),
      ));
  }

  Widget appBarPayment(BuildContext context) {
    return AppBar(
        centerTitle: true,
        backgroundColor: ColorsApp.purple,
        leading: IconButton(
            icon: Icon(Icons.close, color: Colors.white),
            onPressed: () {
              Navigator.of(context).pop();
            }));
  }
}
