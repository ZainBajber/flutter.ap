import 'package:flutter/material.dart';

void main() {
  runApp(MyInteractiveApp());
}

class MyInteractiveApp extends StatefulWidget {
  @override
  _MyInteractiveAppState createState() => _MyInteractiveAppState();
}

class _MyInteractiveAppState extends State<MyInteractiveApp> {
  String message ='أستغفرالله';
  String message1 ='الحمدلله';
  String message2 ='الله أكبر';
  int counter = 0;
  int counter1 = 0;
  int counter2 = 0;


  void updateMessage() {
    setState(() {
      message = 'أستغفرالله';
      counter++;
    });
  }

  void updateMessage1() {
    setState(() {
      message1 = 'الحمدلله';
      counter1++;
    });
  }
  void updateMessage2() {
    setState(() {
      message2 = 'الله أكبر';
      counter2++;
    });
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold( drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(child: Center(
              child:Text('القائمة الجاذبيه'),
            ))
            ,ListTile(
              leading:Icon(Icons.home),
              title:Text('الصفحة الرئسيه'),
              onTap: (){
                print('on tap');
              },
            ),
            ListTile(
              leading:Icon(Icons.settings),
              title:Text('الأعدادات'),
              onTap: (){
                print('on tap');
              },
            ),
          ],
        ),
      ),
        appBar: AppBar(
          title: Text('مسبحة للأستغفار'),
          actions: [
            PopupMenuButton(itemBuilder: (context)=>[
              PopupMenuItem(child: Text('الأعدادات'),
                onTap: (){},
              ),
              PopupMenuItem(child: Text('مساعدة'),
                onTap: (){},
              ) ])
          ],
        ),

        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(style: TextStyle(
                  fontSize:20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black
              ),

                  message)
              ,Text("$counter"),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: updateMessage,
                child: Text(style: TextStyle(
                    fontSize:20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black
                ),

                    '+'),
              ),


              SizedBox(height:20),
              Text(style: TextStyle(
                  fontSize:20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black
              ),

                  message1),
              Text("$counter1"),
              SizedBox(height:20),
              ElevatedButton(
                onPressed: updateMessage1,
                child: Text(
                    '+',
                style: TextStyle(
                  fontSize:20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black
                ),),
              ),
              SizedBox(height: 20),
              Text(  style: TextStyle(
                  fontSize:20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black
              ),
                  message2),
              Text("$counter2"),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: updateMessage2,
                child: Text(style: TextStyle(
                    fontSize:20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black
                ),

                    '+'),
              ),

            ],
          ),

        ),

      ),
    );
  }
}