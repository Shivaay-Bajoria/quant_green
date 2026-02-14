import 'package:flutter/material.dart';
import 'package:quant_green_app/screens/login.dart';
import 'package:quant_green_app/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'QuantGreen',
      theme: AppTheme.lightTheme,
      home: LoginScreen(),
    );
  }
}
