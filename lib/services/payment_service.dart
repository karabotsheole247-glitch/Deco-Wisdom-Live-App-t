import 'package:flutter/material.dart';

class PaymentService {
  // Simulating PayFast Integration for South Africa
  static void processPayFastPayment({
    required BuildContext context,
    required String eventName,
    required double amount,
  }) {
    // In a full mobile build, this connects securely to PayFast API (Cards, Instant EFT, Debit Order)
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.grey[900],
          title: const Text('PayFast Secure Checkout', style: TextStyle(color: Colors.orangeAccent)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Event: $eventName', style: const TextStyle(color: Colors.white)),
              const SizedBox(height: 8),
              Text('Total Amount: R${amount.toStringAsFixed(2)}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              const Text('Select Payment Method:', style: TextStyle(color: Colors.grey, fontSize: 12)),
              const SizedBox(height: 8),
              const Text('• Credit / Debit Card (Visa, Mastercard)', style: TextStyle(color: Colors.white70)),
              const Text('• Instant EFT (Absa, FNB, Nedbank, Standard Bank)', style: TextStyle(color: Colors.white70)),
            ],
          ),
          actions: [
            TextButton(
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
              onPressed: () => Navigator.of(context).pop(),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              child: const Text('Pay Now', style: TextStyle(color: Colors.black)),
              onPressed: () {
                Navigator.of(context).pop();
                _showSuccessMessage(context, eventName);
              },
            ),
          ],
        );
      },
    );
  }

  static void _showSuccessMessage(BuildContext context, String eventName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Payment Successful! QR Code & Stream Link generated for $eventName'),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 4),
      ),
    );
  }
}
