import 'package:flutter/material.dart';
import 'login_page.dart';

class StartPage extends StatelessWidget {
  const StartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Color(0xFFBDA6CE),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: height * 0.07),

            Center(
              child: Text(
                "Welcome To\nDayFlow",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: width * 0.09,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            SizedBox(height: height * 0.05),

            Center(
              child: Image.asset(
                'assets/images/logo.png',
                width: width * 0.45,
                height: width * 0.45,
                fit: BoxFit.contain,
              ),
            ),

            const Spacer(),

            Center(
              child: SizedBox(
                width: width * 0.70,
                height: height * 0.08,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[300],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginPage(),
                      ),
                    );
                  },
                  child: Text(
                    "Start!",
                    style: TextStyle(
                      fontSize: width * 0.08,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(height: height * 0.08),

            Padding(
              padding: EdgeInsets.only(bottom: height * 0.02),
              child: Text(
                "teks hak cipta",
                style: TextStyle(
                  fontSize: width * 0.035,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}