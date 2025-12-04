//Main File
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'pages/intro_page.dart';
import 'repo/user_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => UserProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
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
