//Page 01 : Login & Signup Page
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:health_mate_1/pages/datainput_page.dart';
import 'package:health_mate_1/pages/signup_page.dart';
import 'package:health_mate_1/repo/dbconnection.dart';
import 'package:provider/provider.dart';
import 'package:health_mate_1/repo/user_provider.dart';

class LoginPage extends StatefulWidget {
  const LoginPage ({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

  class _LoginPageState extends State<LoginPage> {

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            width: double.infinity,
            height: MediaQuery.of(context).size.height,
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
                            "Welcome to",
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
                      child: Image.asset('lib/images/character.png',
                      width: 70, height: 70),
                    ),
                  ],
                ),

                SizedBox(height: 50),

                Padding(
                  padding: const EdgeInsets.only(right: 200),
                  child:
                  Text(
                    "Your User Name :", style: GoogleFonts.poppins(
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
                    controller: usernameController,
                    cursorHeight: 15,
                    cursorWidth: 1,
                    decoration: InputDecoration(
                      labelText: "Enter your 'HEALTHMATE' username",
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

                SizedBox(height: 20),

                Padding(
                  padding: const EdgeInsets.only(right: 250),
                  child:
                  Text(
                    "Password :", style: GoogleFonts.poppins(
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
                    controller: passwordController,
                    obscureText: true,
                    cursorHeight: 15,
                    cursorWidth: 1,
                    decoration: InputDecoration(
                      labelText: "Enter your 'HEALTHMATE' password",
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

                SizedBox(height: 40),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center, // center vertically
                  children: [
                    GestureDetector(
                      onTap: () async {
                        Dbconnection db = Dbconnection();

                        String userName = usernameController.text;
                        String password = passwordController.text;

                        if (userName.isEmpty || password.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Please input Username & Password')),
                          );
                          return;
                        }

                        bool isValid = await db.checkUserCredentials(userName, password);

                        //Provider usage for state management
                        if (isValid) {
                          Provider.of<UserProvider>(context, listen: false).setUsername(userName);
                          Navigator.push(context, MaterialPageRoute(
                            builder: (context) => const DatainputPage(),
                          ));
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Invalid Username or Password')),
                          );
                        }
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
                            "Log In with HEALTHMATE",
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

                SizedBox(height: 30),

                Padding(
                  padding: const EdgeInsets.all(10),
                  child:
                  Text(
                    "Dont have a 'HEALTHMATE' account?", style: GoogleFonts.poppins(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                SizedBox(height:30),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center, // center vertically
                  children: [
                    GestureDetector(
                      onTap: () {
                        //Navigate to Login Page
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SignupPage(),
                          ),
                        );
                      },
                      child: Container(
                        height: 40,
                        width: 250,
                        decoration: BoxDecoration(
                        color: const Color.fromARGB(130, 72, 57, 16),
                        borderRadius: BorderRadius.circular(50),
                        ),
                        child: Center(
                          child: Text(
                            "Sign Up with HEALTHMATE",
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
        ),
      ),
    );
  }
}