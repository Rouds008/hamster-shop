import 'package:flutter/material.dart';

class ConfirmationScreen extends StatelessWidget {
  final int orderId;
  final double total;
  final int itemCount;
  final String name;
  final String address;

  const ConfirmationScreen({
    super.key,
    required this.orderId,
    required this.total,
    required this.itemCount,
    required this.name,
    required this.address,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Confirmed'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Icon(Icons.check_circle, color: Colors.green, size: 100),
            const SizedBox(height: 16),
            const Text(
              'Order placed successfully!',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            Text('Order number: #$orderId'),
            const SizedBox(height: 8),
            Text('Items: $itemCount'),
            const SizedBox(height: 8),
            Text('Total: \$${total.toStringAsFixed(2)}'),
            const SizedBox(height: 8),
            Text('Deliver to: $name'),
            Text(address),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
                child: const Text('Back to Home'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}