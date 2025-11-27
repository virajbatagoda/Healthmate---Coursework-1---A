import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:health_mate_1/pages/datainput_page.dart';
import 'package:health_mate_1/pages/intro_page.dart';

class RecordinputPage extends StatelessWidget {
  const RecordinputPage ({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        color: const Color.fromARGB(58, 186, 159, 90),

        child: Column(
          children: [
            
            SizedBox(height: 50),

            Padding(padding: const EdgeInsets.all(5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text("Record Your Work-Out", 
                    style: GoogleFonts.fugazOne(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: const Color.fromARGB(255, 72, 57, 16),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            Padding(padding: const EdgeInsets.all(10),
              child: Row(
                children: [
                  SizedBox(width: 30),
                  Column(
                    children: [
                      Image.asset('lib/images/calendar.png',
                        height: 30,
                        width: 30,
                      ),
                    ],
                  ),
                  SizedBox(width: 20),
                  Column(
                    children: [
                      Text("Date", style: GoogleFonts.poppins (
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: const Color.fromARGB(255, 72, 57, 16),
                        ),
                      ),
                    ],
                  ),
                  
                  SizedBox(width: 80),

                  SizedBox(
                    width: 160,
                    height: 40,
                    child: TextField(
                      cursorHeight: 17,
                      cursorWidth: 1,
                      decoration: InputDecoration(
                        labelText: "YYYY-MM-DD",
                        labelStyle: GoogleFonts.poppins(
                          fontSize: 10,
                          color: const Color.fromARGB(163, 72, 57, 16),
                        ),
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
                ],
              ),
            ),

            Padding(padding: const EdgeInsets.all(10),
              child: Row(
                children: [
                  SizedBox(width: 30),
                  Column(
                    children: [
                      Image.asset('lib/images/water.png',
                        height: 30,
                        width: 30,
                      ),
                    ],
                  ),
                  SizedBox(width: 20),
                  Column(
                    children: [
                      Text("Water Intake", style: GoogleFonts.poppins (
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: const Color.fromARGB(255, 72, 57, 16),
                        ),
                      ),
                    ],
                  ),
                  
                  SizedBox(width: 15),

                  SizedBox(
                    width: 160,
                    height: 40,
                    child: TextField(
                      cursorHeight: 17,
                      cursorWidth: 1,
                      decoration: InputDecoration(
                        labelText: "Water Consumption - L",
                        labelStyle: GoogleFonts.poppins(
                          fontSize: 10,
                          color: const Color.fromARGB(163, 72, 57, 16),
                        ),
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
                ],
              )
            ),
            
            Padding(padding: const EdgeInsets.all(10),
              child: Row(
                children: [
                  SizedBox(width: 30),
                  Column(
                    children: [
                      Image.asset('lib/images/calories.png',
                        height: 30,
                        width: 30,
                      ),
                    ],
                  ),
                  SizedBox(width: 20),
                  Column(
                    children: [
                      Text("Cal. Burned", style: GoogleFonts.poppins (
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: const Color.fromARGB(255, 72, 57, 16),
                        ),
                      ),
                    ],
                  ),
                  
                  SizedBox(width: 26),

                  SizedBox(
                    width: 160,
                    height: 40,
                    child: TextField(
                      cursorHeight: 17,
                      cursorWidth: 1,
                      decoration: InputDecoration(
                        labelText: "Cal. Burned",
                        labelStyle: GoogleFonts.poppins(
                          fontSize: 10,
                          color: const Color.fromARGB(163, 72, 57, 16),
                        ),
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
                ],
              ),
            ),

            Padding(padding: const EdgeInsets.all(10),
              child: Row(
                children: [
                  SizedBox(width: 30),
                  Column(
                    children: [
                      Image.asset('lib/images/step.png',
                        height: 30,
                        width: 30,
                      ),
                    ],
                  ),
                  SizedBox(width: 20),
                  Column(
                    children: [
                      Text("Steps Count", style: GoogleFonts.poppins (
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: const Color.fromARGB(255, 72, 57, 16),
                        ),
                      ),
                    ],
                  ),
                  
                  SizedBox(width: 22),

                  SizedBox(
                    width: 160,
                    height: 40,
                    child: TextField(
                      cursorHeight: 17,
                      cursorWidth: 1,
                      decoration: InputDecoration(
                        labelText: "Steps Walked",
                        labelStyle: GoogleFonts.poppins(
                          fontSize: 10,
                          color: const Color.fromARGB(163, 72, 57, 16),
                        ),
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
                ],
              )
            ),

            SizedBox(height: 25),

            Row(
              children: [
                Column(
                  children: [
                    Padding(padding: const EdgeInsets.only(left: 25),
                      child: Container(
                          height: 50,
                          width: 100,
                          decoration: BoxDecoration(
                          color: const Color.fromARGB(65, 72, 57, 16),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Text("Submit", style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Padding(padding: const EdgeInsets.only(left: 30),
                      child: Container(
                          height: 50,
                          width: 100,
                          decoration: BoxDecoration(
                          color: const Color.fromARGB(65, 72, 57, 16),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Text("Update", style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Padding(padding: const EdgeInsets.only(left: 30),
                      child: Container(
                          height: 50,
                          width: 100,
                          decoration: BoxDecoration(
                          color: const Color.fromARGB(65, 72, 57, 16),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Text("Delete", style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),

            SizedBox(height: 40),

            Row(
              children: [
                Column(
                  children: [
                    Padding(padding: const EdgeInsets.only(left: 30),
                      child: Image.asset('lib/images/user.png',
                        height: 200,
                        width: 200,
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 40),
                Column(
                  children: [
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const DatainputPage()
                              ),
                            );
                          },
                          child: Container(
                            height: 50,
                            width: 70,
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(65, 72, 57, 16),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(
                              child:
                              Image.asset('lib/images/back.png',
                                height: 60,
                                width: 60,
                              ),
                            ),
                          ),  
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const IntroPage()
                              ),
                            );
                          },
                          child: Container(
                            height: 50,
                            width: 70,
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(65, 72, 57, 16),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(
                              child:
                              Image.asset('lib/images/exit.png',
                                height: 60,
                                width: 60,
                              ),
                            ),
                          ),  
                        ),
                      ],
                    ),
                  ],
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
