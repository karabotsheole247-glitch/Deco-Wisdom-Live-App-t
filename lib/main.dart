import 'package:flutter/material.dart';
import 'services/payment_service.dart'; // We are importing your new payment file here!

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
      appBar: AppBar(title: const Text('DECO WISDOM LIVE'), backgroundColor: Colors.black),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // Upcoming Event Card connected to PaymentService
          const Text('📅 UPCOMING EVENTS', style: TextStyle(color: Colors.orangeAccent, fontWeight: FontWeight.bold)),
          Card(
            color: Colors.grey[900],
            child: ListTile(
              title: const Text('African Praise Festival 2026', style: TextStyle(color: Colors.white)),
              subtitle: const Text('Ticket: R150.00', style: TextStyle(color: Colors.grey)),
              trailing: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                onPressed: () {
                  // This connects to the service you just added!
                  PaymentService.processPayFastPayment(
                    context: context, 
                    eventName: 'African Praise Festival 2026', 
                    amount: 150.00
                  );
                },
                child: const Text('Buy Ticket'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
