import 'package:flutter/material.dart';

import 'change_password_screen.dart';
import 'notifications_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Settings"),
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),

        children: [

          ListTile(
            leading: const Icon(Icons.lock),
            title: const Text("Change Password"),

            trailing:
                const Icon(Icons.arrow_forward_ios),

            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      const ChangePasswordScreen(),
                ),
              );
            },
          ),

          const Divider(),

          ListTile(
            leading:
                const Icon(Icons.notifications),

            title: const Text("Notifications"),

            trailing:
                const Icon(Icons.arrow_forward_ios),

            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      const NotificationsScreen(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}