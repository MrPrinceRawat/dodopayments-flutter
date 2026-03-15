import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../client.dart';
import '../models/checkout_session.dart';
import '../models/shared.dart';

class DodoCheckoutButton extends StatefulWidget {
  final DodoPayments client;
  final List<CartItem> productCart;
  final CustomerRequest? customer;
  final String? returnUrl;
  final String? discountCode;
  final void Function(String paymentId)? onSuccess;
  final VoidCallback? onCancel;
  final Widget child;

  const DodoCheckoutButton({
    super.key,
    required this.client,
    required this.productCart,
    this.customer,
    this.returnUrl,
    this.discountCode,
    this.onSuccess,
    this.onCancel,
    required this.child,
  });

  @override
  State<DodoCheckoutButton> createState() => _DodoCheckoutButtonState();
}

class _DodoCheckoutButtonState extends State<DodoCheckoutButton> {
  bool _loading = false;

  Future<void> _handleTap() async {
    if (_loading) return;
    setState(() => _loading = true);

    try {
      final session = await widget.client.checkoutSessions.create(
        CheckoutSessionCreateParams(
          productCart: widget.productCart,
          customer: widget.customer,
          returnUrl: widget.returnUrl ?? 'https://dodopayments.com',
          discountCode: widget.discountCode,
        ),
      );

      if (!mounted) return;

      final result = await Navigator.of(context).push<String?>(
        MaterialPageRoute(
          builder: (_) => _CheckoutWebView(
            checkoutUrl: session.checkoutUrl,
            returnUrl: widget.returnUrl ?? 'https://dodopayments.com',
          ),
        ),
      );

      if (result != null && widget.onSuccess != null) {
        widget.onSuccess!(result);
      } else if (result == null && widget.onCancel != null) {
        widget.onCancel!();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Checkout failed: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _handleTap,
      child: _loading
          ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2))
          : widget.child,
    );
  }
}

class _CheckoutWebView extends StatefulWidget {
  final String checkoutUrl;
  final String returnUrl;

  const _CheckoutWebView({required this.checkoutUrl, required this.returnUrl});

  @override
  State<_CheckoutWebView> createState() => _CheckoutWebViewState();
}

class _CheckoutWebViewState extends State<_CheckoutWebView> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(NavigationDelegate(
        onNavigationRequest: (request) {
          if (request.url.startsWith(widget.returnUrl)) {
            final uri = Uri.parse(request.url);
            final paymentId = uri.queryParameters['payment_id'];
            Navigator.of(context).pop(paymentId);
            return NavigationDecision.prevent;
          }
          return NavigationDecision.navigate;
        },
      ))
      ..loadRequest(Uri.parse(widget.checkoutUrl));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.of(context).pop(null),
        ),
      ),
      body: WebViewWidget(controller: _controller),
    );
  }
}
