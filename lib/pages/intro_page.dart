//Starting Page
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:health_mate_1/pages/login_page.dart';

class IntroPage extends StatefulWidget {
  const IntroPage({super.key});

  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //Setting a background color to back ground
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: const Color.fromARGB(58, 186, 159, 90),
        //Setting alignment
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // center vertically
          crossAxisAlignment: CrossAxisAlignment.center, // center horizontally
          children: [
            // Image
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Image.asset('lib/images/bikeman.png'),
            ),
            //Text 01
            Padding(
              padding: EdgeInsets.all(0),
              child: Text(
                "Track Your Daily Workouts",
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 89, 63, 7),
                ),
              )
            ),
            Padding(
              padding: EdgeInsets.all(0),
              child: Text(
                "HEALTHMATE",
                style: GoogleFonts.fugazOne(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 89, 63, 7),
                ),
              )
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(0,0,0,20),
              child: Text(
                "Manages your lifestyle",
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 89, 63, 7),
                ),
              )
            ),
            //Button 01
            GestureDetector(
              onTap: () {
                //Navigate to Login Page
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const LoginPage(),
                  ),
                );
              },
              child: Container(
                height: 50,
                width: 200,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 72, 57, 16),
                  borderRadius: BorderRadius.circular(50),
                  //border: Border.all(color: const Color.fromARGB(255, 72, 53, 6), width: 1),
                  boxShadow: [BoxShadow(
                    color: Colors.grey,
                    blurRadius: 10,
                    offset: Offset(3, 10),
                  )]
                ),
                  child: Center(
                    child: Text(
                      "Get Started",
                      style: GoogleFonts.poppins(
                        fontSize: 15,
                        color: Colors.white,
                      ),
                    ),
                  ),
              ),
            ),
          ],
        )
     ),
    );
  }
}