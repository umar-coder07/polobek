import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'dars_2.dart';
// Dars2 sahifasini import qiling
// import 'package:polobek/dars_2.dart';

class Dars1 extends StatefulWidget {
  const Dars1({super.key});

  @override
  State<Dars1> createState() => _SignInPageState();
}

class _SignInPageState extends State<Dars1> {
  // Telefon raqamini nazorat qilish uchun controller
  final TextEditingController _phoneController = TextEditingController();

  // Xatolik matnini saqlash uchun o'zgaruvchi
  String? _errorText;

  void _validateAndSignIn() {
    setState(() {

      if (_phoneController.text.isEmpty) {
        _errorText = "Telefon raqamingizni kiriting!";
      } else if (_phoneController.text.length < 9) {
        _errorText = "Raqamni to'liq kiriting (masalan: 12 345 67 89)";
      } else {
        _errorText = null;
        // Hammasi to'g'ri bo'lsa, keyingi sahifaga (OTP sahifasiga) o'tish
        Get.to(() => const Dars2());

      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 80),
            // Logotip qismi
            Center(child: _buildLogo()),
            const SizedBox(height: 60),

            const Text("Hello,", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
            const Text("Your are welcome", style: TextStyle(fontSize: 18, color: Colors.grey)),
            const SizedBox(height: 40),

            // Phone Number Input
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Phone Number", style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                TextField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    hintText: "+998",
                    errorText: _errorText, // Xatolik bo'lsa ko'rsatadi
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    focusedBorder: OutlineInputBorder(
                      borderSide: const BorderSide(color: Colors.green, width: 2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),

            // Sign In Button
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: _validateAndSignIn, // Tekshiruv funksiyasi
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00B341),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text("Sign In", style: TextStyle(color: Colors.white, fontSize: 18)),
              ),
            ),

            const SizedBox(height: 25),
            const Center(child: Text("Or Sign in With", style: TextStyle(color: Colors.grey))),
            const SizedBox(height: 20),

            // Google Icon Placeholder
            Center(
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Image.network("https://tinyurl.com/google-icon-logo", height: 30, errorBuilder: (c, e, s) => const Icon(Icons.g_mobiledata, size: 30)),
              ),
            ),

            const SizedBox(height: 40),

            // Sign Up linki - GetX orqali Dars2 ga o'tadi
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Don't have an account? "),
                GestureDetector(
                  onTap: () {

                    Get.to(() => const Dars2());
                    print("Dars2 sahifasiga o'tilmoqda...");
                  },
                  child: const Text(
                    "Sign up",
                    style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.circle, color: Colors.green, size: 30),
        const SizedBox(width: 8),
        const Text("PDP Academy", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
      ],
    );
  }
}