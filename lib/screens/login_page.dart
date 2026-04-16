import 'package:flutter/material.dart';
import 'package:to_do_list/screens/home_page.dart';
import 'register_page.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    Widget loginButton(IconData icon, String text) {
      return Container(
        width: width * 0.85,
        height: height * 0.075,
        margin: EdgeInsets.only(bottom: height * 0.025),
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: Colors.black, width: 1.4),
          boxShadow: [
            BoxShadow(
              blurRadius: 3,
              offset: Offset(1, 3),
              color: Colors.black26,
            ),
          ],
        ),
        child: Row(
          children: [
            SizedBox(width: width * 0.05),
            Icon(icon, size: width * 0.07),
            Expanded(
              child: Center(
                child: Text(text, style: TextStyle(fontSize: width * 0.05)),
              ),
            ),
            SizedBox(width: width * 0.1),
          ],
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFBDA6CE),
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.topLeft,
              child: IconButton(
                icon: const Icon(Icons.arrow_back, size: 30),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),

            SizedBox(height: height * 0.02),

            CircleAvatar(
              radius: width * 0.22,
              backgroundColor: Colors.grey[300],
            ),

            SizedBox(height: height * 0.03),

            Text(
              "Masuk untuk melanjutkan",
              style: TextStyle(fontSize: width * 0.05),
            ),

            SizedBox(height: height * 0.05),

            loginButton(Icons.g_mobiledata, "Login dengan Google"),
            loginButton(Icons.facebook, "Login dengan Facebook"),
            loginButton(Icons.email, "Login dengan Email"),

            SizedBox(height: height * 0.03),

            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const RegisterPage()),
                );
              },
              child: RichText(
                text: TextSpan(
                  style: TextStyle(color: Colors.black, fontSize: width * 0.04),
                  children: const [
                    TextSpan(text: "Belum punya akun? "),
                    TextSpan(
                      text: "Daftar",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: height * 0.08),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.08),
              child: Text(
                "Saya sudah membaca dan menyetujui Perjanjian Pengguna dan Kebijakan Privasi DayFlow",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: width * 0.035),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
