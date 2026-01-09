import 'package:blood/screens/add.dart';
import 'package:blood/screens/home.dart';
import 'package:blood/screens/update.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Blood Donation App',
      routes: {'/': (context) => HomePage(), '/add': (context) => Add(), '/update':(context)=>Update()},
      initialRoute: '/',
    );
  }
}
