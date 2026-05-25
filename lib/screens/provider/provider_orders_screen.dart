import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProviderOrdersScreen extends StatelessWidget {
  static const routeName = '/provider-orders';

  const ProviderOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    final gold = Theme.of(context).colorScheme.secondary;

    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return const Scaffold(
        body: Center(child: Text("User not logged in")),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Orders"),
      ),

      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('providers')
            .doc(user.uid)
            .snapshots(),

        builder: (context, providerSnapshot) {

          if (providerSnapshot.hasError) {
            return const Center(
              child: Text("Error loading provider data"),
            );
          }

          if (providerSnapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (!providerSnapshot.hasData ||
              !providerSnapshot.data!.exists) {
            return const Center(
              child: Text("Provider profile not found"),
            );
          }

          final providerData =
              providerSnapshot.data!.data()
                  as Map<String, dynamic>?;

          if (providerData == null) {
            return const Center(
              child: Text("No provider data found"),
            );
          }

          final providerName =
              (providerData['name'] ?? "").toString().trim();

          if (providerName.isEmpty) {
            return const Center(
              child: Text("Invalid provider name"),
            );
          }

          // 🔥 ORDERS STREAM
          return StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('orders')
                .where(
                  'providerName',
                  isEqualTo: providerName,
                )
                .orderBy(
                  'createdAt',
                  descending: true,
                )
                .snapshots(),

            builder: (context, orderSnapshot) {

              if (orderSnapshot.hasError) {
                return const Center(
                  child: Text(
                    "Error loading orders (Index required in Firestore)",
                  ),
                );
              }

              if (orderSnapshot.connectionState ==
                  ConnectionState.waiting) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }

              if (!orderSnapshot.hasData ||
                  orderSnapshot.data!.docs.isEmpty) {
                return const Center(
                  child: Text("No Orders Yet"),
                );
              }

              final orders = orderSnapshot.data!.docs;

              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: orders.length,

                itemBuilder: (context, index) {

                  final order = orders[index];

                  final data =
                      order.data()
                          as Map<String, dynamic>;

                  final customerName =
                      data['name'] ?? "Customer";

                  final category =
                      data['category'] ?? "";

                  final address =
                      data['address'] ?? "";

                  final phone =
                      data['phone'] ?? "";

                  final paymentMethod =
                      data['paymentMethod'] ?? "Cash";

                  final orderStatus =
                      data['orderStatus'] ?? "pending";

                  final paymentStatus =
                      data['paymentStatus'] ?? "pending";

                  return Container(
                    margin: const EdgeInsets.only(bottom: 14),
                    padding: const EdgeInsets.all(14),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,

                          children: [

                            Text(
                              category,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),

                            statusChip(orderStatus, primary),
                          ],
                        ),

                        const SizedBox(height: 10),

                        Text("Customer: $customerName"),
                        Text("Phone: $phone"),
                        Text("Address: $address"),

                        const SizedBox(height: 10),

                        Row(
                          children: [
                            Text("Payment: $paymentMethod"),
                            const SizedBox(width: 10),
                            statusChip(paymentStatus, gold),
                          ],
                        ),

                        const SizedBox(height: 14),

                        buildActions(
                          order.id,
                          orderStatus,
                          context,
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }

  // 🔥 STATUS CHIP
  Widget statusChip(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          color: color,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  // 🔥 ACTION BUTTONS
  Widget buildActions(
    String orderId,
    String status,
    BuildContext context,
  ) {
    final primary =
        Theme.of(context).colorScheme.primary;

    if (status == "pending") {
      return ElevatedButton(
        onPressed: () =>
            updateStatus(orderId, "accepted"),
        child: const Text("Accept Order"),
      );
    }

    if (status == "accepted") {
      return ElevatedButton(
        onPressed: () =>
            updateStatus(orderId, "in_progress"),
        child: const Text("Start Work"),
      );
    }

    if (status == "in_progress") {
      return ElevatedButton(
        onPressed: () =>
            updateStatus(orderId, "delivered"),
        child: const Text("Mark as Delivered"),
      );
    }

    return Text(
      "Completed",
      style: TextStyle(
        color: primary,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  // 🔥 UPDATE STATUS
  Future<void> updateStatus(
    String orderId,
    String newStatus,
  ) async {
    await FirebaseFirestore.instance
        .collection('orders')
        .doc(orderId)
        .update({
      "orderStatus": newStatus,
    });
  }
}