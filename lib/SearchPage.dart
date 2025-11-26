import 'package:flutter/material.dart';
class SearchPage extends StatelessWidget {
  final items = [
    "العنصر الأول",
    "العنصر الثاني",
    "العنصر الثالث",
    "العنصر الرابع",
    "العنصر الخامس",
    "العنصر السادس",
    "العنصر السابع",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      body: ListView.builder(
        padding: EdgeInsets.only(top: 15),
        itemCount: items.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.symmetric(vertical: 5, horizontal: 15),
            child: ListTile(
              title: Text(items[index]),
              leading: Icon(Icons.list),
              trailing: Icon(Icons.arrow_forward_ios),
            ),
          );
        },
      ),
    );
  }
}