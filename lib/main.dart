import 'package:flutter/material.dart';

void main() {
  runApp(const BanglaPay());
}

class BanglaPay extends StatelessWidget {
  const BanglaPay({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BanglaPay',
      theme: ThemeData(
        colorSchemeSeed: Colors.pink,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      appBar: AppBar(
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
        title: const Text('BanglaPay'),
        actions: const [
          Icon(Icons.notifications_outlined),
          SizedBox(width: 16),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: Colors.pink,
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('আমার ব্যালেন্স',
                      style: TextStyle(color: Colors.white)),
                  SizedBox(height: 10),
                  Text('৳ ২৫,৫০০.০০',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      )),
                  Text('Demo Balance',
                      style: TextStyle(color: Colors.white70)),
                ],
              ),
            ),
            const SizedBox(height: 25),
            const Text('সেবাসমূহ',
                style: TextStyle(
                    fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            Wrap(
              spacing: 12,
              runSpacing: 18,
              children: [
                service(Icons.send, 'Send Money'),
                service(Icons.account_balance_wallet, 'Cash Out'),
                service(Icons.add_circle, 'Add Money'),
                service(Icons.payment, 'Payment'),
                service(Icons.phone_android, 'Recharge'),
                service(Icons.receipt_long, 'History'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget service(IconData icon, String name) {
    return SizedBox(
      width: 95,
      child: Column(
        children: [
          CircleAvatar(
            radius: 27,
            backgroundColor: Colors.pink.shade100,
            child: Icon(icon, color: Colors.pink),
          ),
          const SizedBox(height: 7),
          Text(name, textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
