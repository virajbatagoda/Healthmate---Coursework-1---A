import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:health_mate_1/pages/recordinput_page.dart';
import 'package:intl/intl.dart';
import 'package:health_mate_1/repo/dbconnection.dart';
import 'package:shared_preferences/shared_preferences.dart';


class DatainputPage extends StatefulWidget{
  const DatainputPage ({super.key});
  
  @override
  State<DatainputPage> createState() => _DatainputPageState();
  
}

class _DatainputPageState extends State<DatainputPage> {
  Map<String, dynamic>? todayRecord;
  Map<String, dynamic>? historyRecord;
  final TextEditingController searchDateController = TextEditingController();

  @override
  void initState() {
    super.initState();
    fetchTodayRecord();
  }

  Future<String?> getLoggedUser() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? username = prefs.getString('username');
    print("Logged User: $username");
    return username; // 'username' is the key used when saving the login
  }

  Future<void> fetchTodayRecord() async {
    String? username = await getLoggedUser(); // replace with logged-in username
    String todayDate = DateFormat('yyyy-MM-dd').format(DateTime.now());

    Dbconnection db = Dbconnection();
    List<Map<String, dynamic>> records = await db.getHealthRecords();

    print('Today Date: $todayDate');
    print('DB Records: $records');

    Map<String, dynamic>? record = records.firstWhere(
      (r) => r['userName'] == username && r['date'] == todayDate,
      orElse: () => {},
    );

    setState(() {
      todayRecord = record.isEmpty ? null : record;
    });
  }

  Future<void> fetchHistoryRecord() async {
    String? username = await getLoggedUser(); // later replace with logged-in user
    String searchDate = searchDateController.text.trim();

    if (searchDate.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please enter a date")),
      );
      return;
    }

    Dbconnection db = Dbconnection();
    List<Map<String, dynamic>> records = await db.getHealthRecords();

    Map<String, dynamic>? record = records.firstWhere(
      (r) => r['userName'] == username && r['date'] == searchDate,
      orElse: () => {},
    );

    setState(() {
      historyRecord = record.isNotEmpty ? record : null;
    });

    print("History Record: $historyRecord");
  }

  @override
  Widget build (BuildContext context) {
    var todayDate = DateFormat('yyyy-MM-dd').format(DateTime.now());
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea( 
        child: SingleChildScrollView(
          child : Container(
            width: double.infinity,
            height: MediaQuery.of(context).size.height,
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
                        child: Text("Today's Summary - $todayDate", style: GoogleFonts.poppins(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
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
                        Padding(padding: const EdgeInsets.only(left:60),
                          child: Container(
                            height: 50,
                            width: 100,
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(52, 72, 57, 16),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(
                              child: Text(
                                "${todayRecord?['water'] ?? '0'} L",
                                style: GoogleFonts.poppins(fontSize: 15),
                              ),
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
                        Padding(padding: const EdgeInsets.only(left: 39),
                          child: Container(
                            height: 50,
                            width: 100,
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(52, 72, 57, 16),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(
                              child: Text(
                                "${todayRecord?['calories'] ?? '0'}",
                                style: GoogleFonts.poppins(fontSize: 15),
                              ),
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
                        Padding(padding: const EdgeInsets.only(left: 71),
                          child: Container(
                            height: 50,
                            width: 100,
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(52, 72, 57, 16),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(
                              child: Text(
                                "${todayRecord?['steps'] ?? '0'}",
                                style: GoogleFonts.poppins(fontSize: 15),
                              ),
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
                            controller: searchDateController,
                            onSubmitted: (value) => fetchHistoryRecord(),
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
                              "Date : ${historyRecord?['date'] ?? '--'}",
                              style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.bold, color: const Color.fromARGB(175, 75, 54, 24)),
                            ),
                            Text(
                              "Water Intake : ${historyRecord?['water'] ?? '--'} L",
                              style: GoogleFonts.poppins(fontSize: 13, color: Colors.white),
                            ),
                            Text(
                              "Calories Burned : ${historyRecord?['calories'] ?? '--'} kCal",
                              style: GoogleFonts.poppins(fontSize: 13, color: Colors.white),
                            ),
                            Text(
                              "Steps Count : ${historyRecord?['steps'] ?? '--'}",
                              style: GoogleFonts.poppins(fontSize: 13, color: Colors.white),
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
        ),
      ),
    );
  }
}