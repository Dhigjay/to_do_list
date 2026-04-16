import 'package:flutter/material.dart';
import 'login_page.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    Widget inputField(String hint, IconData icon) {
      return Container(
        width: width * 0.85,
        height: height * 0.075,
        margin: EdgeInsets.only(bottom: height * 0.025),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: Colors.black, width: 1.3),
          boxShadow: const [
            BoxShadow(
              blurRadius: 3,
              offset: Offset(1, 3),
              color: Colors.black26,
            ),
          ],
        ),
        child: TextField(
          decoration: InputDecoration(
            border: InputBorder.none,
            prefixIcon: Icon(icon),
            hintText: hint,
            contentPadding: const EdgeInsets.symmetric(vertical: 20),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFE491C9),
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

            SizedBox(height: height * 0.04),

            inputField("Nama Lengkap", Icons.person),
            inputField("Email", Icons.email),
            inputField("Password", Icons.lock),

            SizedBox(height: height * 0.03),

            SizedBox(
              width: width * 0.5,
              height: height * 0.07,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                onPressed: () {},
                child: Text(
                  "Daftar",
                  style: TextStyle(fontSize: width * 0.05, color: Colors.black),
                ),
              ),
            ),

            SizedBox(height: height * 0.04),

            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                );
              },
              child: RichText(
                text: TextSpan(
                  style: TextStyle(color: Colors.black, fontSize: width * 0.04),
                  children: const [
                    TextSpan(text: "Sudah punya akun? "),
                    TextSpan(
                      text: "Masuk",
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
