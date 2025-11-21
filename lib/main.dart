import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: TextFieldPage(),
  ));
}

class TextFieldPage extends StatefulWidget {
  const TextFieldPage({super.key});

  @override
  State<TextFieldPage> createState() => _TextFieldPageState();
}

class _TextFieldPageState extends State<TextFieldPage> {
  TextEditingController _controller1 = TextEditingController();
  TextEditingController _controller2 = TextEditingController();

  void _login() {
    setState(() {
      _controller2.text = _controller1.text;
    });
  }

  void _navigator() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TowPage(
          name: _controller1.text,
        ),
      ),
    );
  }

  void _navigator1() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TowPage1(
          name: _controller1.text,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home Page'),
        backgroundColor: Colors.blueGrey,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            SizedBox(height: 20),

            // TextField 1
            TextField(
              controller: _controller1,
              decoration: InputDecoration(
                labelText: 'الحقل الأول',
                hintText: 'زين',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),

            SizedBox(height: 20),

            // TextField 2 (read only)
            TextField(
              controller: _controller2,
              readOnly: true,
              decoration: InputDecoration(
                labelText: 'الحقل الثاني',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueGrey,
              ),
              onPressed: _login,
              child: Text('نسخ النص'),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueGrey,
              ),
              onPressed: _navigator,
              child: Text('صفحة عرض الأسم'),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueGrey,
              ),
              onPressed: _navigator1,
              child: Text('الصفحة الثانية'),
            ),
          ],
        ),
      ),
    );
  }
}

class TowPage extends StatelessWidget {
  final String name;
  const TowPage({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tow Page'),
        backgroundColor: Colors.blueGrey,
      ),
      body: Center(
        child: Text(
          name,
          style: TextStyle(fontSize: 25),
        ),
      ),
    );
  }
}

class TowPage1 extends StatefulWidget {
  final String name;
  const TowPage1({super.key, required this.name});

  @override
  State<TowPage1> createState() => _TowPage1State();
}

class _TowPage1State extends State<TowPage1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tow Page1'),
        backgroundColor: Colors.blueGrey,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Text(
              widget.name,
              style: TextStyle(fontSize: 25),
            ),
          ),
          SizedBox(height: 20),
          Text('data'),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blueGrey,
            ),
            child: Text('Back'),
          ),
        ],
      ),
    );
  }
}
