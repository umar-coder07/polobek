import 'package:flutter/material.dart';
import 'dart:async'; // Future.delayed uchun kerak
import 'package:polobek/dars_1.dart';
import 'package:polobek/dars_2.dart';

import 'dars_1.dart'; // Bu keyingi (Sign In) sahifangiz bo'lishi kerak

class Dars extends StatelessWidget {
  const Dars({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // 3 sekund kutib keyingi sahifaga o‘tish
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          PageRouteBuilder(
            transitionDuration: const Duration(milliseconds: 700),
            pageBuilder: (_, __, ___) => const Dars1(), // Keyingi sahifa nomi
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
                  final tween = Tween(
                    begin: const Offset(0, 1),
                    end: Offset.zero,
                  ).chain(CurveTween(curve: Curves.easeOut));
                  return SlideTransition(
                    position: animation.drive(tween),
                    child: child,
                  );
                },
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Container(
          // Skrinshotingizdagi logotip atrofidagi ko'k ramka
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            border: Border.all(
              color: const Color(0xFF2E3E5C), // To'q ko'k rangli border
              width: 2,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            // Ramka faqat logotipni o'rash uchun
            children: [
              // Logotipdagi yashil doira
              const Icon(Icons.circle, color: Colors.green, size: 45),
              const SizedBox(width: 12),
              // PDP Academy yozuvi
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "PDP",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      height: 1.0, // Qatorlar orasidagi bo'shliqni kamaytiradi
                    ),
                  ),
                  Text(
                    "Academy",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF00B341), // PDP yashil rangi
                      height: 1.0,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
