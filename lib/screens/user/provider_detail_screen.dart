import 'package:flutter/material.dart';
import 'order_screen.dart';
import 'chat_screen.dart';

class ProviderDetailScreen extends StatelessWidget {
  final String providerId; // ✅ IMPORTANT
  final String name;
  final String category;
  final String price;

  const ProviderDetailScreen({
    super.key,
    required this.providerId,
    required this.name,
    required this.category,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    final gold = Theme.of(context).colorScheme.secondary;

    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // 🔥 HEADER
            Container(
              height: 230,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: LinearGradient(
                  colors: [primary, gold],
                ),
              ),
              child: const Center(
                child: Icon(Icons.person, size: 90, color: Colors.white),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              name,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),

            const SizedBox(height: 6),

            Text(
              category,
              style: TextStyle(color: primary),
            ),

            const SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: const [
                    Icon(Icons.star, color: Colors.amber),
                    SizedBox(width: 4),
                    Text("4.5 Rating"),
                  ],
                ),
                Text(
                  "Rs $price",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: primary,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // 🔥 ORDER BUTTON
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => OrderScreen(
                         providerId: providerId,
                        providerName: name,
                        category: category,
                        price: price,
                      ),
                    ),
                  );
                },
                child: const Text("Order Now"),
              ),
            ),

            const SizedBox(height: 10),

            // 💬 CHAT BUTTON
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ChatScreen(
                        providerId: providerId, // ✅ FIXED
                        providerName: name,
                      ),
                    ),
                  );
                },
                child: const Text("Chat Now"),
              ),
            ),

            const SizedBox(height: 10),

            Center(
              child: Text(
                "Secure booking • No hidden charges",
                style: TextStyle(color: Colors.grey.shade600),
              ),
            ),
          ],
        ),
      ),
    );
  }
}