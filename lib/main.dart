import 'package:flutter/material.dart';
import 'login_page.dart';

void main() {
  runApp(const DonationApp());
}

class DonationApp extends StatelessWidget {
  const DonationApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Donation App',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        scaffoldBackgroundColor: const Color(0xFF5DDAD0),
      ),
      home: const LoginPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

