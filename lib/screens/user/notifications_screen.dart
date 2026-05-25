import 'package:flutter/material.dart';

class NotificationsScreen extends StatefulWidget {
  static const routeName = '/notifications';

  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState
    extends State<NotificationsScreen> {

  bool orderNotifications = true;
  bool chatNotifications = true;
  bool promoNotifications = false;

  @override
  Widget build(BuildContext context) {

    final primary =
        Theme.of(context).colorScheme.primary;

    final gold =
        Theme.of(context).colorScheme.secondary;

    return Scaffold(

      appBar: AppBar(
        title: const Text("Notifications"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            // 🔥 TOP CARD
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [primary, gold],
                ),

                borderRadius:
                    BorderRadius.circular(22),
              ),

              child: const Column(
                children: [

                  Icon(
                    Icons.notifications_active,
                    color: Colors.white,
                    size: 45,
                  ),

                  SizedBox(height: 12),

                  Text(
                    "Manage your notification preferences",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // 🔥 SETTINGS CARD
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                    BorderRadius.circular(22),

                boxShadow: [
                  BoxShadow(
                    color:
                        Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  )
                ],
              ),

              child: Column(
                children: [

                  SwitchListTile(
                    value: orderNotifications,

                    activeColor: gold,

                    title: const Text(
                      "Order Notifications",
                    ),

                    subtitle: const Text(
                      "Receive updates for new orders",
                    ),

                    onChanged: (value) {
                      setState(() {
                        orderNotifications = value;
                      });
                    },
                  ),

                  const Divider(height: 1),

                  SwitchListTile(
                    value: chatNotifications,

                    activeColor: gold,

                    title: const Text(
                      "Chat Notifications",
                    ),

                    subtitle: const Text(
                      "Receive messages alerts",
                    ),

                    onChanged: (value) {
                      setState(() {
                        chatNotifications = value;
                      });
                    },
                  ),

                  const Divider(height: 1),

                  SwitchListTile(
                    value: promoNotifications,

                    activeColor: gold,

                    title: const Text(
                      "Promotional Notifications",
                    ),

                    subtitle: const Text(
                      "Offers & promotions updates",
                    ),

                    onChanged: (value) {
                      setState(() {
                        promoNotifications = value;
                      });
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}