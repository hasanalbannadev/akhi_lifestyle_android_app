import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/utils/dialogs.dart';
import 'package:akhi_lifestyle/core/utils/snack.dart';

/// Card / mobile-banking payment page. The backend finishes by redirecting to
/// <site>/order/<orderNo>?paid=1|0 — we catch that and return to the app.
class SslCommerzWebViewScreen extends StatefulWidget {
  const SslCommerzWebViewScreen({super.key, required this.url, required this.orderNo});

  final String url;
  final String orderNo;

  @override
  State<SslCommerzWebViewScreen> createState() => _SslState();
}

class _SslState extends State<SslCommerzWebViewScreen> {
  late final WebViewController _c;
  bool _loading = true;
  bool _done = false;

  @override
  void initState() {
    super.initState();
    _c = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(NavigationDelegate(
        onNavigationRequest: (r) => _check(r.url) ? NavigationDecision.prevent : NavigationDecision.navigate,
        onUrlChange: (c) => _check(c.url ?? ''),
        onPageFinished: (_) {
          if (mounted) setState(() => _loading = false);
        },
      ))
      ..loadRequest(Uri.parse(widget.url));
  }

  /// Returns true when the URL was the finish redirect (and we handled it).
  bool _check(String url) {
    final u = Uri.tryParse(url);
    if (u == null || _done || !u.path.contains('/order/') || !u.queryParameters.containsKey('paid')) {
      return false;
    }
    _done = true;
    final ok = u.queryParameters['paid'] == '1';
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (ok) {
        context.go(Routes.orderSuccessPath(widget.orderNo));
      } else {
        context.go(Routes.orderPath(widget.orderNo));
        showSnack(context, 'Payment was not completed', error: true);
      }
    });
    return true;
  }

  Future<void> _close() async {
    final leave = await confirmDialog(context,
        title: 'Cancel payment?', message: 'Your order is saved. You can pay later from My Orders.');
    if (leave && mounted) context.go(Routes.orderPath(widget.orderNo));
  }

  @override
  Widget build(BuildContext context) => PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) _close();
        },
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Secure Payment'),
            leading: IconButton(icon: const Icon(Icons.close), onPressed: _close),
          ),
          body: Stack(children: [
            WebViewWidget(controller: _c),
            if (_loading) const Center(child: CircularProgressIndicator()),
          ]),
        ),
      );
}
