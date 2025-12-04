//Signup with healthmate
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:health_mate_1/pages/login_page.dart';
import 'package:health_mate_1/pages/signupok_page.dart';
import 'package:health_mate_1/repo/dbconnection.dart';

class SignupPage extends StatefulWidget {
  const SignupPage ({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController bloodController = TextEditingController();
  final TextEditingController heightController = TextEditingController();
  final TextEditingController weightController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child : Container(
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
                  padding: const EdgeInsets.only(right: 180),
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
                    controller: usernameController,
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
                  EdgeInsets.symmetric(horizontal: 28),
                  child: Row(
                    children: [
                      const SizedBox(width: 10),
                      Text(
                        "Age :",
                        style: GoogleFonts.poppins(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 140),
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
                  EdgeInsets.symmetric(horizontal: 25),
                  child: Row(
                    children: [
                      //Age Textfield
                      SizedBox(
                        width: 155,
                        height: 40,
                        child: TextField(
                          controller: ageController,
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

                      SizedBox(width: 25),

                      SizedBox(
                        width: 155,
                        height: 40,
                        child: TextField(
                          controller: bloodController,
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
                  EdgeInsets.symmetric(horizontal: 25),
                  child: Row(
                    children: [
                      const SizedBox(width: 10),
                      Text(
                        "Height - Cm :",
                        style: GoogleFonts.poppins(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width:86),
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
                  EdgeInsets.symmetric(horizontal: 26),
                  child: Row(
                    children: [
                      //Age Textfield
                      SizedBox(
                        width: 155,
                        height: 40,
                        child: TextField(
                          controller: heightController,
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

                      SizedBox(width: 24),

                      SizedBox(
                        width: 155,
                        height: 40,
                        child: TextField(
                          controller: weightController,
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
                    controller: passwordController,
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

                SizedBox(height: 40),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center, // center vertically
                  children: [
                    GestureDetector(
                      onTap: () async{
                        Dbconnection db = Dbconnection();

                        String userName = usernameController.text;
                        String age = ageController.text;
                        String bloodGrp = bloodController.text;
                        String height = heightController.text;
                        String weight = weightController.text;
                        String password = passwordController.text;

                        if (userName.isEmpty || age.isEmpty || bloodGrp.isEmpty || height.isEmpty || weight.isEmpty || password.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Complete all field to complete Sign Up')),
                          );
                          return;
                        }

                        bool usernameTaken = await db.checkUsernameExists(userName);

                        if (usernameTaken) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Username is already taken - Try a different Username...")),
                          );
                          return;
                        }

                        if (num.tryParse(ageController.text.trim()) == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Age must be numeric')),
                          );
                          return;
                        }

                        if (num.tryParse(heightController.text.trim()) == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Height must be numeric')),
                          );
                          return;
                        }

                        if (num.tryParse(weightController.text.trim()) == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Weight must be numeric')),
                          );
                          return;
                        }

                        await db.insertUserRecord({
                          'userName': usernameController.text,
                          'age': int.parse(ageController.text),
                          'bloodGrp': bloodController.text,
                          'height': double.parse(heightController.text),
                          'weight': double.parse(weightController.text),
                          'password': passwordController.text,
                        });
                        //Navigate to Login Page
                        await db.printUsers();

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                          builder: (context) => const SignupokPage(),
                          ),
                        );
                      },
                      child: Container(
                        height: 50,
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
                  ],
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
                            builder: (context) => const LoginPage(),
                          ),
                        );
                      },
                      child : Container(
                        height: 50,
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
        ),
      ),
    );
  }
}