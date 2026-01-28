import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:polobek/DARS/dars_4.dart';

import 'package:get/get.dart';

class UserController extends GetxController {
  var userName = "".obs; // Ismni kuzatib boriladigan (observable) o'zgaruvchi
}
class Dars3 extends StatefulWidget {
  const Dars3({super.key});

  @override

  State<Dars3> createState() => _Dars3State();
}

class _Dars3State extends State<Dars3> {
  final TextEditingController pinController = TextEditingController();

  // Klaviatura tugmasini bosganda raqam qo'shish funksiyasi
  void _onKeyTap(String value) {
    if (pinController.text.length < 4) {
      setState(() {
        pinController.text += value;
      });
    }
  }

  // Backspace (o'chirish) funksiyasi
  void _onBackspace() {
    if (pinController.text.isNotEmpty) {
      setState(() {
        pinController.text = pinController.text.substring(0, pinController.text.length - 1);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          // 1. Logotip
          _buildLogo(),
          const SizedBox(height: 60),

          // 2. PIN Code Fields
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: PinCodeTextField(
              appContext: context,
              length: 4,
              controller: pinController,
              readOnly: true, // Tizim klaviaturasi chiqmasligi uchun
              animationType: AnimationType.fade,
              pinTheme: PinTheme(
                shape: PinCodeFieldShape.box,
                borderRadius: BorderRadius.circular(12),
                fieldHeight: 70,
                fieldWidth: 60,
                activeColor: Colors.green,
                inactiveColor: Colors.grey.shade300,
                selectedColor: Colors.green,
                activeFillColor: Colors.white,
              ),
              onChanged: (value) {},
              onCompleted: (value) {
                Get.snackbar("Muvaffaqiyatli", "Kod kiritildi: $value",
                    backgroundColor: Colors.green, colorText: Colors.white);
                Navigator.push(context, MaterialPageRoute(builder: (context) => Dars4()));
              },
            ),
          ),

          const SizedBox(height: 20),
          // 3. Qayta yuborish matni
          const Text.rich(
            TextSpan(
              children: [
                TextSpan(text: "Send again after ", style: TextStyle(color: Colors.grey)),
                TextSpan(
                  text: "( 59 seconds )",
                  style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),

          const Spacer(),

          // 4. Custom Numeric Keypad (Dizayndagi klaviatura)
          _buildCustomKeypad(),
        ],
      ),
    );
  }

  // Figma logotipi
  Widget _buildLogo() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.circle, color: Colors.green, size: 35),
        const SizedBox(width: 8),
        const Text(
          "PDP Academy",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  // Raqamli klaviatura vidjeti
  Widget _buildCustomKeypad() {
    return Container(
      color: const Color(0xFFF2F2F2),
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Column(
        children: [
          _buildKeyRow(["1", "2", "3"]),
          _buildKeyRow(["4", "5", "6"]),
          _buildKeyRow(["7", "8", "9"]),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              const SizedBox(width: 80, child: Icon(Icons.arrow_forward, color: Colors.grey)),
              _buildKeyButton("0"),
              SizedBox(
                width: 80,
                child: IconButton(
                  onPressed: _onBackspace,
                  icon: const Icon(Icons.backspace_outlined, color: Colors.black),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildKeyRow(List<String> keys) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: keys.map((key) => _buildKeyButton(key)).toList(),
      ),
    );
  }

  Widget _buildKeyButton(String value) {
    return InkWell(
      onTap: () => _onKeyTap(value),
      child: SizedBox(
        width: 80,
        child: Center(
          child: Text(
            value,
            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
        ),
      ),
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
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          PageRouteBuilder(
            transitionDuration: const Duration(milliseconds: 700),
            pageBuilder: (_, __, ___) =>  Dars4(), // Keyingi sahifa nomi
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
