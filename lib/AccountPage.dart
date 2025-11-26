import 'package:flutter/material.dart';
class AccountPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 45,
              backgroundColor: Colors.blueGrey[200],
              child: Icon(
                Icons.person,
                size: 60,
                color: Colors.blueGrey[700],
              ),
            ),
            SizedBox(height: 15),
            Text(
              "اسم المستخدم",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text("example@email.com",
                style: TextStyle(color: Colors.grey[600])),
          ],
        ),
      ),
    );
  }
}