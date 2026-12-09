import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:akhi_lifestyle/core/config/app_config.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';

/// A page of the shop website (About, Privacy, Terms, Return policy) shown
/// inside the app. tel:/mailto:/other links open in their own app.
class WebPageScreen extends StatefulWidget {
  const WebPageScreen({super.key, required this.path, required this.title});

  final String path;
  final String title;

  @override
  State<WebPageScreen> createState() => _WebPageState();
}

class _WebPageState extends State<WebPageScreen> {
  late final WebViewController _c;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    final p = widget.path.startsWith('/') ? widget.path : '/${widget.path}';
    _c = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(NavigationDelegate(
        onNavigationRequest: (r) {
          if (r.url.startsWith('http')) return NavigationDecision.navigate;
          launchUrl(Uri.parse(r.url), mode: LaunchMode.externalApplication);
          return NavigationDecision.prevent;
        },
        onPageFinished: (_) {
          if (mounted) setState(() => _loading = false);
        },
      ))
      ..loadRequest(Uri.parse('${AppConfig.siteUrl}$p'));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(widget.title)),
        body: Stack(children: [
          WebViewWidget(controller: _c),
          if (_loading) const Center(child: CircularProgressIndicator(color: AppColors.primary)),
        ]),
      );
}
