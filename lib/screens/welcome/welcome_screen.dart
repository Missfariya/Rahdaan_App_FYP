import 'package:flutter/material.dart';

import '../auth/login_screen.dart';

class WelcomeScreen extends StatelessWidget {
  static const routeName = '/welcome';

  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final primary =
        Theme.of(context).colorScheme.primary;

    final gold =
        Theme.of(context).colorScheme.secondary;

    final background =
        Theme.of(context).scaffoldBackgroundColor;

    return Scaffold(
      backgroundColor: background,

      body: Container(

        // 🔥 FULL SCREEN BACKGROUND
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              background,
              gold.withOpacity(0.10),
              background,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: SafeArea(
          child: Padding(

            // 🔥 IMAGE LEFT/RIGHT SPACE COVER KARNE KE LIYE
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
            ),

            child: Column(
              children: [

                const SizedBox(height: 28),

                // 🔥 TOP CONTENT
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                  ),

                  child: Column(
                    children: [

                      // 🔥 LOGO
                      Image.asset(
                        'assets/images/logo.png',
                        height: 68,
                      ),

                      const SizedBox(height: 20),

                      // 🔥 DESCRIPTION
                      Text(
                        'Premium tailoring services for men & women with style, elegance and convenience.',

                        textAlign: TextAlign.center,

                        style: TextStyle(
                          color: primary,
                          fontSize: 17,
                          height: 1.6,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      const SizedBox(height: 18),

                      // 🔥 PREMIUM TAG
                      Container(

                        padding:
                            const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 10,
                        ),

                        decoration: BoxDecoration(

                          // 🔥 SAME COLOR COMBINATION
                          gradient: LinearGradient(
                            colors: [
                              primary.withOpacity(0.92),
                              gold.withOpacity(0.92),
                            ],
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                          ),

                          borderRadius:
                              BorderRadius.circular(30),

                          boxShadow: [
                            BoxShadow(
                              color:
                                  gold.withOpacity(0.22),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),

                        child: const Row(
                          mainAxisSize:
                              MainAxisSize.min,

                          children: [

                            Icon(
                              Icons.workspace_premium,
                              color: Colors.white,
                              size: 18,
                            ),

                            SizedBox(width: 8),

                            Text(
                              "Elegant • Trusted • Modern",

                              style: TextStyle(
                                color: Colors.white,
                                fontWeight:
                                    FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 26),

                // 🔥 IMAGE SECTION
                Expanded(
                  child: Container(

                    width: double.infinity,

                    decoration: BoxDecoration(

                      borderRadius:
                          BorderRadius.circular(34),

                      boxShadow: [

                        BoxShadow(
                          color:
                              primary.withOpacity(0.15),

                          blurRadius: 20,

                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),

                    child: ClipRRect(

                      borderRadius:
                          BorderRadius.circular(34),

                      child: Image.asset(

                        'assets/images/welcome_screen_img.png',

                        // 🔥 LEFT/RIGHT SPACE COVER
                        width: double.infinity,

                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 28),

                // 🔥 JOIN BUTTON
                SizedBox(
                  width: double.infinity,

                  child: ElevatedButton(

                    style: ElevatedButton.styleFrom(

                      // 🔥 SAME TAG BACKGROUND COLORS
                      backgroundColor:
                          const Color(0xFFC7A56A),

                      foregroundColor:
                          Colors.white,

                      elevation: 10,

                      shadowColor:
                          gold.withOpacity(0.35),

                      padding:
                          const EdgeInsets.symmetric(
                        vertical: 18,
                      ),

                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(18),
                      ),
                    ).copyWith(

                      // 🔥 HOVER / PRESS EFFECT
                      overlayColor:
                          WidgetStateProperty.resolveWith(
                        (states) {

                          if (states.contains(
                              WidgetState.hovered)) {

                            return primary
                                .withOpacity(0.18);
                          }

                          if (states.contains(
                              WidgetState.pressed)) {

                            return primary
                                .withOpacity(0.25);
                          }

                          return null;
                        },
                      ),

                      // 🔥 HOVER SHADOW EFFECT
                      elevation:
                          WidgetStateProperty.resolveWith(
                        (states) {

                          if (states.contains(
                              WidgetState.hovered)) {
                            return 14;
                          }

                          return 8;
                        },
                      ),
                    ),

                    onPressed: () {

                      Navigator.pushReplacementNamed(
                        context,
                        LoginScreen.routeName,
                      );
                    },

                    child: const Text(

                      'Join Raahdan',

                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.6,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 28),
              ],
            ),
          ),
        ),
      ),
    );
  }
}