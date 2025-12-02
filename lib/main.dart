import 'package:flutter/material.dart'; //Importing Android style design
import 'pages/intro_page.dart'; //Allows to user intro_page class

void main() { //Start of the app
  runApp(const MyApp()); //Says to run app using the main 'MyApp' widget, Const means 'Not Changing'
}

class MyApp extends StatefulWidget { //This says that the 'My App' widget will not change and calls the behaviour of 'Stateless Widget'
  const MyApp ({super.key}); 
  @override
  State<MyApp> createState() => _MyAppState();
  
}

class _MyAppState extends State<MyApp> {
 //Constuctor of the 'My App' class, 'super.key' is the key value sent to the parent class 'Stateless Widger'
  @override //overriding the parent class
  Widget build (BuildContext context) {
    return const MaterialApp( //Says that return a Android style material app
      debugShowCheckedModeBanner: false,
      home: IntroPage(), //Setting up the 1st page of the app
    );
  }
}
