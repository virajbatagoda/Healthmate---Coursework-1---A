import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:health_mate_1/pages/recordinput_page.dart';

class DatainputPage extends StatelessWidget{
  const DatainputPage ({super.key});

  @override
  Widget build (BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        color: const Color.fromARGB(58, 186, 159, 90),

        child: Column(
          children: [
            const SizedBox(height: 70),
            Row(
              children: [
                Padding(padding: EdgeInsets.fromLTRB(40, 0, 0, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Lets Records Your", style: GoogleFonts.poppins(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: const Color.fromARGB(255, 72, 57, 16),
                        ),
                      ),
                      Text(
                        "WORKOUT", style: GoogleFonts.fugazOne(
                          fontSize: 27,
                          fontWeight: FontWeight.bold,
                          color: const Color.fromARGB(255, 72, 57, 16),
                        ),
                      )
                    ],
                  ),
                ),
                //Image
                Padding(padding: const EdgeInsets.fromLTRB(120, 0, 0, 10),
                  child: Image.asset('lib/images/user.png', width: 70, height: 70),
                )
              ],
            ),
            SizedBox(height: 10),
            Column(
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const RecordinputPage(),
                      ),
                    );
                  },
                  child: Container(
                    width: 335,
                    height: 50,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(129, 72, 57, 16),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Center(
                      child: Text(
                        "Add / Update Your Activities", style: GoogleFonts.poppins(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 30),
            Column(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(padding: const EdgeInsets.fromLTRB(40,0,0,0),
                    child: Text("Today's Summary :", style: GoogleFonts.poppins(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      )
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 30),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Padding(padding: const EdgeInsets.only(left:40),
                      child: Image.asset('lib/images/water.png', width: 40, height: 40),
                    ),
                    Padding(padding: const EdgeInsets.only(left:40),
                      child: Text("Warer Intake", style: GoogleFonts.poppins(
                        fontSize: 15,
                      ),),
                    ),
                    Padding(padding: const EdgeInsets.only(left:50),
                      child: Container(
                        height: 50,
                        width: 100,
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(52, 72, 57, 16),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    )
                  ],
                ),
              ],
            ),
            SizedBox(height: 10),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Padding(padding: const EdgeInsets.only(left:40),
                      child: Image.asset('lib/images/calories.png', width: 40, height: 40),
                    ),
                    Padding(padding: const EdgeInsets.only(left:40),
                      child: Text("Calories Burned", style: GoogleFonts.poppins(
                        fontSize: 15,
                      ),),
                    ),
                    Padding(padding: const EdgeInsets.only(left: 26),
                      child: Container(
                        height: 50,
                        width: 100,
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(52, 72, 57, 16),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    )
                  ],
                ),
              ],
            ),
            SizedBox(height: 10),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Padding(padding: const EdgeInsets.only(left:40),
                      child: Image.asset('lib/images/step.png', width: 40, height: 40),
                    ),
                    Padding(padding: const EdgeInsets.only(left:40),
                      child: Text("Step Count", style: GoogleFonts.poppins(
                        fontSize: 15,
                      ),),
                    ),
                    Padding(padding: const EdgeInsets.only(left: 62),
                      child: Container(
                        height: 50,
                        width: 100,
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(52, 72, 57, 16),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    )
                  ],
                ),
              ],
            ),
            SizedBox(height: 30),

            Row(
              children: [
                SizedBox(width: 40),
                Column(
                  children: [
                    Text("History Records : ", style: GoogleFonts.poppins(
                        fontSize : 15,
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 10),
                Column(
                  children: [ 
                    SizedBox(
                      width: 180,
                      height: 40,
                      child: TextField(
                        cursorHeight: 10,
                        cursorWidth: 1,
                        decoration: InputDecoration(
                          labelText: "YYYY-MM-DD",
                          labelStyle: GoogleFonts.poppins(
                            fontSize: 13,
                            color: const Color.fromARGB(163, 72, 57, 16),
                          ),
                          prefixIcon: const Icon(Icons.calendar_month),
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
              ],
            ),

            SizedBox(height: 20),
            Column(
              children: [
                Container(
                  width: 335,
                  height: 100,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(79, 72, 57, 16),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Padding (padding: EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Date : ", style: GoogleFonts.poppins(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          "Water Intake : ", style: GoogleFonts.poppins(
                            fontSize: 13,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          "Calories Burned : ", style: GoogleFonts.poppins(
                            fontSize: 13,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          "Steps Count : ", style: GoogleFonts.poppins(
                            fontSize: 13,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        )
      ),
    );
  }
}