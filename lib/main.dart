
import 'package:flutter/material.dart';

void main() {
  runApp(ProfileApp());
}

class ProfileApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
            title: Text('صفحة البرق نت'),
            centerTitle: true,
            backgroundColor: Colors.blueGrey[700]),
        body: Column(
          children: [
            Container(
              width: double.infinity,
              color: Colors.blueGrey[700],
              height: 150,
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.brown,
                  ),
                  Text(
                    "زين حسين باجبير",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),


                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 20),
                Text('البريد الإلكتروني',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 16,
                    )),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 10),
                Text('رقم الهاتف: 776474928',
                    style: TextStyle(
                      color: Colors.blueGrey,
                      fontSize: 16,
                    )),
              ],
            ),
            Container(
              width: double.infinity,
              height: 100,
              color: Colors.grey,
              child: Column(children: [
                Text(
                  'شبكة البرق نت',
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        Text(
                            'هنا نرحب بكم يامرحبا بكم'),
                Container(
                  width: 350,
                  height: 2,
                  color: Colors.white,
                )

                      ],
                    )
                  ],
                ),
              ]),
            ),
            Container(
              width: double.infinity,
              height: 239,
              color: Colors.grey,
              child: Column(children: [
                Text(
                  'أماكن البيع',
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
                Row(
                  // crossAxisAlignment: CrossAxisAlignment.,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        Text('قريبا ...'),
                        Text('قريبا ...'),
                        Text('قريبا ...'),

                        Container(
                          width: 350,
                          height: 2,
                          color: Colors.white,
                        )
                      ],
                    )
                  ],
                ),
              ]),
            )
          ],
        ),
      ),
    );
  }
}
