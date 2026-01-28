
import 'package:flutter/material.dart';
import 'dart:async';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:device_preview/device_preview.dart';
import 'package:polobek/DARS/dars_5.dart';


class Dars4 extends StatelessWidget {
  const Dars4({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      home: const SplashScreen(),
    );
  }
}

/* ================= SPLASH ================= */
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Get.off(() => const SignInPage());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFF2E3E5C), width: 2),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.circle, color: Colors.green, size: 45),
              const SizedBox(width: 12),
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "PDP",
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "Academy",
                    style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF00B341)),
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

/* ================= SIGN IN ================= */
class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final TextEditingController phone = TextEditingController();
  String? error;

  void signIn() {
    setState(() {
      if (phone.text.isEmpty) {
        error = "Telefon raqam kiriting";
      } else {
        error = null;
        Get.to(() => const SignUpPage());
      }
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [
            const SizedBox(height: 80),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.circle, color: Colors.green),
                SizedBox(width: 8),
                Text(
                  "PDP Academy",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 60),
            TextField(
              controller: phone,
              decoration: InputDecoration(
                hintText: "+998",
                errorText: error,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: signIn,
                child: const Text("Sign In"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/* ================= SIGN UP ================= */
class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final TextEditingController f = TextEditingController();
  final TextEditingController l = TextEditingController();
  bool ok = false;

  void next() {
    if (ok) {
      Get.to(() => const OTPPage());
    } else {
      Get.snackbar("Xato", "Shartlarga rozilik bering");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: const BackButton(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [
            TextField(controller: f, decoration: const InputDecoration(labelText: "First name")),
            const SizedBox(height: 20),
            TextField(controller: l, decoration: const InputDecoration(labelText: "Last name")),
            CheckboxListTile(
              value: ok,
              onChanged: (v) => setState(() => ok = v!),
              title: const Text("Nomerni ko‘rsatish"),
            ),
            ElevatedButton(onPressed: next, child: const Text("Sign Up")),
          ],
        ),
      ),
    );
  }
}

/* ================= OTP ================= */
class OTPPage extends StatefulWidget {
  const OTPPage({super.key});

  @override
  State<OTPPage> createState() => _OTPPageState();
}

class _OTPPageState extends State<OTPPage> {
  final TextEditingController pin = TextEditingController();

  void add(String v) {
    if (pin.text.length < 4) {
      pin.text += v;
      setState(() {});
    }
  }

  void del() {
    if (pin.text.isNotEmpty) {
      pin.text = pin.text.substring(0, pin.text.length - 1);
      setState(() {});
    }
  }

  void confirmOTP() {
    if (pin.text.length == 4) {
      Get.off(() => const HomePage());
    } else {
      Get.snackbar("Xato", "To‘liq kod kiriting");
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const SizedBox(height: 120),
          PinCodeTextField(
            appContext: context,
            length: 4,
            controller: pin,
            readOnly: true,
          ),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              TextButton(onPressed: () => add("1"), child: const Text("1")),
              TextButton(onPressed: () => add("2"), child: const Text("2")),
              TextButton(onPressed: () => add("3"), child: const Text("3")),
            ],
          ),
          IconButton(onPressed: del, icon: const Icon(Icons.backspace)),
          const SizedBox(height: 20),
          ElevatedButton(onPressed: confirmOTP, child: const Text("Confirm OTP")),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}

/* ================= HOME PAGE ================= */
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Map<String, dynamic>> courses = const [
    {"name": "Flutter", "icon": Icons.flutter_dash},
    {"name": "Python", "icon": Icons.code},
    {"name": "Frontend", "icon": Icons.web},
    {"name": "Java", "icon": Icons.coffee},
    {"name": "C++", "icon": Icons.computer},
    {"name": "C#", "icon": Icons.developer_mode},
    {"name": "Android", "icon": Icons.android},
    {"name": "iOS", "icon": Icons.apple},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Hello Firdavs"),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: GridView.builder(
          itemCount: courses.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 20,
            crossAxisSpacing: 20,
            childAspectRatio: 1.1,
          ),
          itemBuilder: (context, index) {
            final course = courses[index];
            return GestureDetector(
              onTap: () {
                if (course["name"] == "Flutter") {
                  Get.to(() => const Dars5());
                } else {
                  Get.snackbar("Info", "${course["name"]} course clicked");
                }
              },
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: course["name"] == "Flutter" ? Colors.green : Colors.grey.shade300,
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(course["icon"], size: 50),
                    const SizedBox(height: 10),
                    Text(
                      course["name"],
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

