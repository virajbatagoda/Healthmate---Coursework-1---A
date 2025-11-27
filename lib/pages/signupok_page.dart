import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:health_mate_1/pages/login_page.dart';
//import 'package:google_fonts/google_fonts.dart';

class SignupokPage extends StatelessWidget {
  const SignupokPage ({super.key});

  @override 
  Widget build (BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: const Color.fromARGB(58, 186, 159, 90),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(padding: EdgeInsets.all(10),
              child: Text(
                "Congratulations!", style:
                GoogleFonts.jotiOne(
                  fontSize: 35,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 89, 63, 7),
                )
              ),
            ),
            Padding(padding: EdgeInsets.all(0),
              child: Text(
                "You Have Succesfully Created Your", style:
                GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 89, 63, 7),
                )
              ),
            ),
            Padding(padding: EdgeInsets.all(10),
              child: Text(
                "HEALTHMATE PROFILE", style:
                GoogleFonts.fugazOne(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 89, 63, 7),
                )
              ),
            ),
            Padding(padding: const EdgeInsets.all(10),
              child: Image.asset('lib/images/success.png'),
            ),
            
            SizedBox(height: 10),

            GestureDetector(
              onTap: () {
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
                ),
                child: Center(
                  child: Text(
                    "Proceed to LOGIN", style: GoogleFonts.poppins(
                      fontSize: 15,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(height: 40),

          ],
        ),
      )
    );
  }
}