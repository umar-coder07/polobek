import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:polobek/DARS/dars3.dart';

class Dars2 extends StatefulWidget {
  const Dars2({super.key});

  @override
  State<Dars2> createState() => _Dars2State();
}

class _Dars2State extends State<Dars2> {
  // Controllerlar
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _phoneController = TextEditingController();

  // Holat o'zgaruvchilari
  bool _isAccepted = false; // Checkbox holati
  String? _fNameError;
  String? _lNameError;

  void _validateAndSignUp() {
    setState(() {
      // Ism tekshiruvi
      _fNameError = _firstNameController.text.isEmpty ? "Ismni kiriting" : null;
      // Familiya tekshiruvi
      _lNameError = _lastNameController.text.isEmpty
          ? "Familiyani kiriting"
          : null;

      if (_fNameError == null && _lNameError == null) {
        if (_isAccepted) {
          // Agar hamma narsa to'g'ri bo'lsa keyingi sahifaga (Dars3)
          // Get.to(() => const Dars3());
          Get.to(Dars3());
        } else {
          // Checkbox belgilanmagan bo'lsa ogohlantirish
          Get.snackbar(
            "Xato",
            "Shartlarga rozilik bildiring!",
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(), // Orqaga qaytish
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Create an account",
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const Text(
              "Let's help you set up your account,\nit won't take long.",
              style: TextStyle(color: Colors.grey, fontSize: 15),
            ),
            const SizedBox(height: 30),

            // First Name
            _buildField(
              "First Name",
              "Enter First Name",
              _firstNameController,
              _fNameError,
              false,
            ),
            const SizedBox(height: 20),

            // Last Name
            _buildField(
              "Last Name",
              "Enter Last Name",
              _lastNameController,
              _lNameError,
              false,
            ),
            const SizedBox(height: 20),

            // Phone Number - Mana shu joyda checkboxga qarab yulduzcha bo'ladi
            _buildField(
              "Phone Number",
              "+998",
              _phoneController,
              null,
              !_isAccepted,
            ),

            const SizedBox(height: 15),

            // Checkbox qismi
            Row(
              children: [
                Checkbox(
                  value: _isAccepted,
                  activeColor: Colors.green,
                  onChanged: (value) {
                    setState(() {
                      _isAccepted = value!;
                    });
                  },
                ),
                const Text(
                  "Nomerni korsatish",
                  style: TextStyle(color: Colors.orange, fontSize: 13),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Sign Up Button
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: _validateAndSignUp,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00B341),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child:  GestureDetector(onTap: (){Get.to(Dars3());},
                  child: Text(
                    "Sign Up",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Umumiy TextField yasovchi funksiya
  Widget _buildField(
    String label,
    String hint,
    TextEditingController controller,
    String? error,
    bool obscure,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          obscureText: obscure, // Mana shu joy yulduzcha qiladi (true bo'lsa)
          obscuringCharacter: '*', // Yulduzcha ko'rinishi uchun
          decoration: InputDecoration(
            hintText: hint,
            errorText: error,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.green, width: 2),
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ],
    );
  }
}
