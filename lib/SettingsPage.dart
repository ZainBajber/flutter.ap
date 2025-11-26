import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Center(
        child: Text(
          "إعدادات التطبيق",
          style: TextStyle(fontSize: 25, color: Colors.blueGrey[700]),
        ),
      ),
    );
  }
}