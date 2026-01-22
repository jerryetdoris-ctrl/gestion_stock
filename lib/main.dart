import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() => runApp(StockApp());

class StockApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: LoginScreen(), // Commence par la connexion sécurisée
    );
  }
}
