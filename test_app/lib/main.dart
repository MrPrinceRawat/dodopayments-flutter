import 'package:flutter/material.dart';
import 'package:dodopayments/dodopayments.dart';

const apiKey = 'YOUR_DODO_API_KEY';

void main() {
  runApp(const DodoTestApp());
}

class DodoTestApp extends StatelessWidget {
  const DodoTestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dodo SDK Test',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      home: const TestScreen(),
    );
  }
}

class TestScreen extends StatelessWidget {
  const TestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dodo = DodoPayments(apiKey: apiKey, environment: DodoEnvironment.test);

    return Scaffold(
      appBar: AppBar(title: const Text('Dodo SDK Test')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Test the checkout flow', style: TextStyle(fontSize: 18)),
            const SizedBox(height: 24),
            DodoCheckoutButton(
              client: dodo,
              productCart: [CartItem(productId: 'pdt_0NaV3RkChl7k6MXlyaHf6', quantity: 1)],
              customer: CustomerRequest(email: 'test@test.com', name: 'Test User'),
              returnUrl: 'https://example.com/success',
              onSuccess: (paymentId) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Payment success: $paymentId'), backgroundColor: Colors.green),
                );
              },
              onCancel: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Payment cancelled'), backgroundColor: Colors.orange),
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text('Pay \$15.00', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
