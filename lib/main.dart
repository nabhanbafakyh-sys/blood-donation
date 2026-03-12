import 'package:blood_donation/presentation/add_donor/add_donor.dart';
import 'package:blood_donation/presentation/edit_donor/edit_page.dart';
import 'package:blood_donation/presentation/home/home.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

void main(List<String> args) async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        '/': (context) => Home(),
        '/add': (context) => AddDonor(),
        '/edit': (context) => EditPage(),
      },
      initialRoute: '/',
    );
  }
}
