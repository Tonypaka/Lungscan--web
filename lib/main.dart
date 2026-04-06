import 'package:flutter/material.dart';
import 'pages/login_page.dart';
import 'pages/register_page.dart';
import 'pages/scan_page.dart';

void main() {
  runApp(const LungScanApp());
}

class LungScanApp extends StatelessWidget {
  const LungScanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginPage(),
        '/register': (context) => RegisterPage(),
        '/scan': (context) => const ScanPage(),
      },
    );
  }
}
