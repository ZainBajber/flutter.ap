import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('مسبحة للأستغفار')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'أستغفرا الله',
                style: TextStyle(fontSize: 18),
              ),
              ElevatedButton(
                onPressed: () {
                  print('تم الضغط على الزر الأول');
                },
                child: Text('+'),
              ),
              SizedBox(height: 30),
              Text(
                'الحمدلله',
                style: TextStyle(fontSize: 18),
              ),
              ElevatedButton(
                onPressed: () {
                  print('تم الضغط على الزر الثاني');
                },
                child: Text('+'),
              ),
              SizedBox(height: 30),
              Text(
                'االله أكبر',
                style: TextStyle(fontSize: 18),
              ),
              ElevatedButton(
                onPressed: () {
                  print('تم الضغط على الزر الثالث');
                },
                child: Text('+'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
