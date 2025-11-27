import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:health_mate_1/pages/login_page.dart';
import 'package:health_mate_1/pages/signupok_page.dart';

class SignupPage extends StatelessWidget {
  const SignupPage ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: const Color.fromARGB(58, 186, 159, 90),
        child: Column(
          children: [
            const SizedBox(height: 70), // space from top
            Row(
              //Text
              children: [
                Padding(
                  padding : EdgeInsets.fromLTRB(40, 0, 0, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Sign Up with",
                        style: GoogleFonts.poppins(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: const Color.fromARGB(255, 72, 57, 16),
                        ),
                      ),
                      SizedBox(height: 0),
                      Text(
                       "HEALTHMATE",
                        style: GoogleFonts.fugazOne(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: const Color.fromARGB(255, 72, 57, 16),
                        ),
                      ),
                    ]
                  ),
                ),
                // Image
                Padding(
                  padding: const EdgeInsets.fromLTRB(60, 0, 0, 20),
                  child: Image.asset('lib/images/doc.png', width: 70, height: 70),
                ),
              ],
            ),
            
            SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.only(right: 185),
              child:
              Text(
                "Enter a User Name :", style: GoogleFonts.poppins(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            SizedBox(height: 10),

            SizedBox(
              width: 340,
              height: 40,
              child: TextField(
                cursorHeight: 15,
                cursorWidth: 1,
                decoration: InputDecoration(
                  labelText: "Setup your 'HEALTHMATE' username",
                  labelStyle: GoogleFonts.poppins(
                    fontSize: 13,
                    color: const Color.fromARGB(163, 72, 57, 16),
                  ),
                  prefixIcon: const Icon(Icons.person),
                  //When text box not focused
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: const BorderSide(
                      color:  Color.fromARGB(163, 72, 57, 16),
                      width: 1.5,
                    ),
                  ),
                  //When text box focused
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: const BorderSide(
                      color:  Color.fromARGB(163, 72, 57, 16),
                      width: 2.0,
                    )
                  )
                ),
              ),
            ),

            SizedBox(height: 10),

            //Text Row
            Padding(padding: const
              EdgeInsets.symmetric(horizontal: 37),
              child: Row(
                children: [
                  Text(
                    "Age :",
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ), 
                  ),
                  const SizedBox(width: 160),
                  Text(
                    "Blood Group :",
                      style: GoogleFonts.poppins(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                  )
                ],
              ),
            ),

            SizedBox(height: 10),

            //Text Field Row
            Padding(padding: const
              EdgeInsets.symmetric(horizontal: 37),
              child: Row(
                children: [
                  //Age Textfield
                  SizedBox(
                    width: 150,
                    height: 40,
                    child: TextField(
                      cursorHeight: 15,
                      cursorWidth: 1,
                      decoration: InputDecoration(
                        labelText: "Age in Years",
                        labelStyle: GoogleFonts.poppins(
                          fontSize: 10,
                          color: const Color.fromARGB(163, 72, 57, 16),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide(
                            color: Color.fromARGB(163, 72, 57, 16),
                            width: 1.5,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide(
                            color: Color.fromARGB(163, 72, 57, 16),
                            width: 2.0,
                          ),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(width: 35),

                  SizedBox(
                    width: 150,
                    height: 40,
                    child: TextField(
                      cursorHeight: 15,
                      cursorWidth: 1,
                      decoration: InputDecoration(
                        labelText: "Blood Group",
                        labelStyle: GoogleFonts.poppins(
                          fontSize: 10,
                          color: const Color.fromARGB(163, 72, 57, 16),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide(
                            color: Color.fromARGB(163, 72, 57, 16),
                            width: 1.5,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide(
                            color: Color.fromARGB(163, 72, 57, 16),
                            width: 2.0,
                          ),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),

            SizedBox(height: 10),

            //Text Row
            Padding(padding: const
              EdgeInsets.symmetric(horizontal: 37),
              child: Row(
                children: [
                  Text(
                    "Height - Cm :",
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ), 
                  ),
                  const SizedBox(width:95),
                  Text(
                    "Weight - Kg :",
                      style: GoogleFonts.poppins(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                  )
                ],
              ),
            ),

            SizedBox(height: 10),

            //Text Field Row
            Padding(padding: const
              EdgeInsets.symmetric(horizontal: 37),
              child: Row(
                children: [
                  //Age Textfield
                  SizedBox(
                    width: 150,
                    height: 40,
                    child: TextField(
                      cursorHeight: 15,
                      cursorWidth: 1,
                      decoration: InputDecoration(
                        labelText: "Height in Cm",
                        labelStyle: GoogleFonts.poppins(
                          fontSize: 10,
                          color: const Color.fromARGB(163, 72, 57, 16),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide(
                            color: Color.fromARGB(163, 72, 57, 16),
                            width: 1.5,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide(
                            color: Color.fromARGB(163, 72, 57, 16),
                            width: 2.0,
                          ),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(width: 35),

                  SizedBox(
                    width: 150,
                    height: 40,
                    child: TextField(
                      cursorHeight: 15,
                      cursorWidth: 1,
                      decoration: InputDecoration(
                        labelText: "Weight in Kg",
                        labelStyle: GoogleFonts.poppins(
                          fontSize: 10,
                          color: const Color.fromARGB(163, 72, 57, 16),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide(
                            color: Color.fromARGB(163, 72, 57, 16),
                            width: 1.5,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide(
                            color: Color.fromARGB(163, 72, 57, 16),
                            width: 2.0,
                          ),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),

            SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.only(right: 220),
              child:
              Text(
                "Set Password :", style: GoogleFonts.poppins(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            SizedBox(height: 10),

            SizedBox(
              width: 340,
              height: 40,
              child: TextField(
                obscureText: true,
                cursorHeight: 15,
                cursorWidth: 1,
                decoration: InputDecoration(
                  labelText: "Setup your 'HEALTHMATE' password",
                  labelStyle: GoogleFonts.poppins(
                    fontSize: 13,
                    color: const Color.fromARGB(163, 72, 57, 16),
                  ),
                  prefixIcon: const Icon(Icons.password),
                  //When text box not focused
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: const BorderSide(
                      color:  Color.fromARGB(163, 72, 57, 16),
                      width: 1.5,
                    ),
                  ),
                  //When text box focused
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: const BorderSide(
                      color:  Color.fromARGB(163, 72, 57, 16),
                      width: 2.0,
                    )
                  )
                ),
              ),
            ),

            SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.center, // center vertically
              children: [
                GestureDetector(
                    onTap: () {
                    //Navigate to Login Page
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SignupokPage(),
                      ),
                    );
                  },
                  child: Container(
                    height: 40,
                    width: 250,
                    decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 72, 57, 16),
                    borderRadius: BorderRadius.circular(50),
                    ),
                    child: Center(
                      child: Text(
                        "Create HEALTHMATE Profile",
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ]
            ),

            SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center, // center vertically
              children: [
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
                  child : Container(
                    height: 40,
                    width: 250,
                    decoration: BoxDecoration(
                    color: const Color.fromARGB(140, 72, 57, 16),
                    borderRadius: BorderRadius.circular(50),
                    ),
                    child: Center(
                      child: Text(
                        "Back to Log In page",
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ]
            ),
          ],
        ),
      ),
    );
  }
}