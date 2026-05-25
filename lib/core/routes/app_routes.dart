import 'package:flutter/material.dart';

import '../../screens/auth/login_screen.dart';
import '../../screens/auth/signup_screen.dart';
import '../../screens/provider/provider_home_screen.dart';
import '../../screens/provider/edit_profile_screen.dart'; // ✅ correct
import '../../screens/provider/role_selection_screen.dart';
import '../../screens/user/categories_screen.dart';
import '../../screens/user/user_home_screen.dart';
import '../../screens/welcome/welcome_screen.dart'; 
import '../../screens/provider/provider_profile_screen.dart';

class AppRoutes {
  static Map<String, WidgetBuilder> get routes => {
        // 🔥 AUTH
        WelcomeScreen.routeName: (_) => const WelcomeScreen(),
        LoginScreen.routeName: (_) => const LoginScreen(),
        SignupScreen.routeName: (_) => const SignupScreen(),
        RoleSelectionScreen.routeName: (_) => const RoleSelectionScreen(),

        // 👤 USER
        UserHomeScreen.routeName: (_) => const UserHomeScreen(),

        // 📦 CATEGORY
        CategoriesScreen.routeName: (context) {
          final args = ModalRoute.of(context)?.settings.arguments;
          final category = args != null ? args as String : "All";
          return CategoriesScreen(category: category);
        },

        // 🧵 PROVIDER
        ProviderHomeScreen.routeName: (_) =>
            const ProviderHomeScreen(),

        // ✅ PROFILE (REAL SCREEN)
        EditProfileScreen.routeName: (_) =>
            const EditProfileScreen(), 

              ProviderProfileScreen.routeName: (_) =>
            const ProviderProfileScreen(),
      };
}