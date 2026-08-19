import 'package:flutter/material.dart';

void main() {
  runApp(const DecoWisdomApp());
}

class DecoWisdomApp extends StatelessWidget {
  const DecoWisdomApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Deco Wisdom Live',
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: Colors.black,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('DECO WISDOM LIVE'),
        backgroundColor: Colors.black,
        elevation: 0,
        actions: [
          // QR Scanner Button for Door Staff
          IconButton(
            icon: const Icon(Icons.qr_code_scanner, color: Colors.orangeAccent),
            onPressed: () {
              _showSnackBar(context, 'Opening QR Ticket Scanner...');
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // 1. LIVE NOW Section
          _buildSectionHeader('🔴 LIVE NOW'),
          _buildCard(
            title: 'Gospel Explosion Live Concert',
            subtitle: 'Minister Zion\n1.2K watching',
            buttonText: 'Watch LIVE',
            buttonColor: Colors.red,
            onPressed: () {
              _showSnackBar(context, 'Launching Live Stream Player...');
            },
          ),
          const SizedBox(height: 24),

          // 2. UPCOMING EVENTS Section
          _buildSectionHeader('📅 UPCOMING EVENTS'),
          _buildCard(
            title: 'African Praise Festival 2026',
            subtitle: '28 June 2026 @ 18:00\nTicket: R150.00',
            buttonText: 'Buy Ticket',
            buttonColor: Colors.blue,
            onPressed: () {
              _showSnackBar(context, 'Redirecting to PayFast Secure Checkout...');
            },
          ),
          const SizedBox(height: 24),

          // 3. EXCLUSIVE VAULT Section (Subscribers Only)
          _buildSectionHeader('🔒 EXCLUSIVE VAULT (Subscribers Only)'),
          _buildCard(
            title: 'Deep House Summit Replay - Set 4',
            subtitle: 'Category: Concerts & Mixes\nRequires Vault Subscription',
            buttonText: 'Play',
            buttonColor: Colors.amber,
            onPressed: () {
              _showSnackBar(context, 'Checking Vault Subscription Status...');
            },
          ),
        ],
      ),
    );
  }

  // Helper method for section headers
  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.orangeAccent,
        ),
      ),
    );
  }

  // Helper method for event cards
  Widget _buildCard({
    required String title,
    required String subtitle,
    required String buttonText,
    required Color buttonColor,
    required VoidCallback onPressed,
  }) {
    return Card(
      color: Colors.grey[900],
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListTile(
          title: Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 6.0),
            child: Text(
              subtitle,
              style: const TextStyle(color: Colors.grey),
            ),
          ),
          isThreeLine: true,
          trailing: ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: buttonColor),
            onPressed: onPressed,
            child: Text(
              buttonText,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }

  // Helper to trigger feedback notifications on screen
  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
