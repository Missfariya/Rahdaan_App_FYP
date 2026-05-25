import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'core/routes/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'screens/welcome/welcome_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const RaahdanApp());
}

class RaahdanApp extends StatelessWidget {
  const RaahdanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Raahdan',
      debugShowCheckedModeBanner: false,
      theme: buildRaahdanTheme(GoogleFonts.poppinsTextTheme()),
      initialRoute: WelcomeScreen.routeName,
      routes: AppRoutes.routes,
    );
  }
}

