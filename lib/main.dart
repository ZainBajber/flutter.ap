import 'package:flutter/material.dart';
import 'package:untitled/AccountPage.dart';
import 'package:untitled/HelpSupportPage.dart';
import 'package:untitled/HomePage.dart';
import 'package:untitled/SearchPage.dart';
import 'package:untitled/SettingsPage.dart';
import 'package:untitled/NotificationsPage.dart';


void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: IndexPage(),
    );
  }
}

class IndexPage extends StatefulWidget {
  @override
  _IndexPageState createState() => _IndexPageState();
}

class _IndexPageState extends State<IndexPage> {
  int currentIndex = 0;

  final pages = [
    HomePage(),
    SearchPage(),
    SettingsPage(),
    AccountPage(),
    HelpSupportPage(),
    NotificationsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        selectedItemColor: Colors.blueGrey[700],
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "الرئيسية"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "البحث"),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "الإعدادات"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "الحساب"),
          BottomNavigationBarItem(icon: Icon(Icons.support_agent), label: "الدعم"),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: "الإشعارات"),


        ],
      ),
    );
  }
}