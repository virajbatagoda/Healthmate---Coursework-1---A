import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:health_mate_1/pages/datainput_page.dart';
import 'package:health_mate_1/pages/intro_page.dart';
import 'package:health_mate_1/repo/dbconnection.dart';

class RecordinputPage extends StatefulWidget {
  const RecordinputPage ({super.key});

  @override
  State<RecordinputPage> createState() => _RecordinputPageState();
}

class _RecordinputPageState extends State<RecordinputPage> {
  //Controller for data input
  TextEditingController usernameController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  TextEditingController waterController = TextEditingController();
  TextEditingController caloriesController = TextEditingController();
  TextEditingController stepsController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height
            ),
            child: Container(
              color: const Color.fromRGBO(186, 159, 90, 0.227),
              child: Column(
                children: [
                  Padding(padding: const EdgeInsets.fromLTRB(15,50,15,20),
                    child: Column(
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

                  Padding(padding: const EdgeInsets.fromLTRB(10,10,10,10),
                    child: Row(
                      children: [
                        SizedBox(width: 30),
                        Column(
                          children: [
                            Image.asset('lib/images/face.png',
                              height: 30,
                              width: 30,
                            ),
                          ],
                        ),
                        SizedBox(width: 20),
                        Column(
                          children: [
                            Text("User", style: GoogleFonts.poppins (
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: const Color.fromARGB(255, 72, 57, 16),
                              ),
                            ),
                          ],
                        ),
                      
                        SizedBox(width: 70),

                        SizedBox(
                          width: 160,
                          height: 40,
                          child: TextField(
                            controller: usernameController,
                            cursorHeight: 17,
                            cursorWidth: 1,
                            decoration: InputDecoration(
                              labelText: "User Name",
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

                  Padding(padding: const EdgeInsets.fromLTRB(10,10,10,10),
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
                      
                        SizedBox(width: 70),

                        SizedBox(
                          width: 160,
                          height: 40,
                          child: TextField(
                            controller: dateController,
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

                  Padding(padding: const EdgeInsets.fromLTRB(10,10,10,10),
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
                            Text("Calories", style: GoogleFonts.poppins (
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: const Color.fromARGB(255, 72, 57, 16),
                              ),
                            ),
                          ],
                        ),
                      
                        SizedBox(width: 46),

                        SizedBox(
                          width: 160,
                          height: 40,
                          child: TextField(
                            controller: caloriesController,
                            cursorHeight: 17,
                            cursorWidth: 1,
                            decoration: InputDecoration(
                              labelText: "Calories Burned",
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

                  Padding(padding: const EdgeInsets.fromLTRB(10,10,10,10),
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
                            Text("Water", style: GoogleFonts.poppins (
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: const Color.fromARGB(255, 72, 57, 16),
                              ),
                            ),
                          ],
                        ),
                      
                        SizedBox(width: 60),

                        SizedBox(
                          width: 160,
                          height: 40,
                          child: TextField(
                            controller: waterController,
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
                    ),
                  ),

                  Padding(padding: const EdgeInsets.fromLTRB(10,10,10,10),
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
                            Text("Steps", style: GoogleFonts.poppins (
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: const Color.fromARGB(255, 72, 57, 16),
                              ),
                            ),
                          ],
                        ),
                      
                        SizedBox(width: 63),

                        SizedBox(
                          width: 160,
                          height: 40,
                          child: TextField(
                            controller: stepsController,
                            cursorHeight: 17,
                            cursorWidth: 1,
                            decoration: InputDecoration(
                              labelText: "Step Count",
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

                  //Submit Button
                  Row(
                    children: [
                      Column(
                        children: [
                          Padding(padding: const EdgeInsets.fromLTRB(20,15,0,0),
                            child : GestureDetector(
                              onTap: () async {
                                Dbconnection db = Dbconnection();

                                // if (userName.isEmpty) {
                                //   ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Hola")),
                                //   );
                                // }

                                await db.insertHealthRecord({
                                  'userName': usernameController.text,
                                  'date' : dateController.text,
                                  'steps' : double.tryParse(stepsController.text)?? 0,
                                  'calories' : double.tryParse(caloriesController.text)?? 0,
                                  'water' : double.tryParse(waterController.text)?? 0,   
                                });
                              
                                await db.printRecords();
                                
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Health Record Successfully Added...')),
                                );
                              },
                              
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
                          ),
                        ],
                      ),

                      Column(
                        children: [
                          Padding(padding: const EdgeInsets.fromLTRB(25,10,0,0),
                            child : GestureDetector(
                              onTap: () async {
                                Dbconnection db = Dbconnection();
                                
                                await db.updateHealthRecord(
                                  usernameController.text,
                                  dateController.text,
                                  {
                                    'calories': double.tryParse(caloriesController.text) ?? 0,
                                    'water': double.tryParse(waterController.text) ?? 0,
                                    'steps': double.tryParse(stepsController.text) ?? 0,
                                  },
                                );

                                await db.printRecords();
                                
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Health Record Successfully Updated...')),
                                );
                              },
                              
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
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          Padding(padding: const EdgeInsets.fromLTRB(25,10,0,0),
                            child : GestureDetector(
                              onTap: () async {
                                Dbconnection db = Dbconnection();
                                
                                int deletedRows = await db.deleteHealthRecord(
                                  usernameController.text,
                                  dateController.text,
                                );

                                if (deletedRows > 0) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('Health Record Deleted Successfully...')),
                                  );
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('No Record Found to Delete...')),
                                  );
                                }                               
                              },

                              child: Container(
                                height: 50,
                                width: 100,
                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(65, 72, 57, 16),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Center(
                                  child: Text("Remove", style: GoogleFonts.poppins(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ), 
                          ),
                        ],
                      ),
                    ],
                  ),

                  SizedBox(height: 10),

                  Row(
                    children: [
                      Column(
                        children: [
                          Padding(padding: const EdgeInsets.fromLTRB(20,30,0,0),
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
                                
                          SizedBox(height: 30),
                        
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
                      ),
                    ],                        
                  ),

                  SizedBox(height: 30),

                  Column(
                    children: [
                      Text("H  E  A  L  T  H  M  A  T  E", style: GoogleFonts.poppins(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: const Color.fromARGB(146, 186, 159, 90),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
