import 'package:flutter/material.dart';

class Accountpage extends StatelessWidget {
  const Accountpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      body: Center(
        child: Container(
          padding: EdgeInsets.all(25),
          margin: EdgeInsets.symmetric(horizontal: 25),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 10,
                spreadRadius: 2,
                offset: Offset(0, 4),
              ),
            ],
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // صورة الحساب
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

              // اسم المستخدم
              Text(
                'اسم المستخدم',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueGrey[800],
                ),
              ),

              SizedBox(height: 5),

              // الايميل
              Text(
                'example@email.com',
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.grey[600],
                ),
              ),

              SizedBox(height: 20),
              Divider(),

              // تعديل الملف الشخصي
              ListTile(
                leading: Icon(Icons.edit, color: Colors.blueGrey[700]),
                title: Text('تعديل الملف الشخصي'),
                trailing: Icon(Icons.arrow_forward_ios, size: 18),
                onTap: () {},
              ),
              Divider(),

              // تغيير كلمة المرور
              ListTile(
                leading: Icon(Icons.lock, color: Colors.blueGrey[700]),
                title: Text('تغيير كلمة المرور'),
                trailing: Icon(Icons.arrow_forward_ios, size: 18),
                onTap: () {},
              ),
              Divider(),

              // تسجيل الخروج
              ListTile(
                leading: Icon(Icons.logout, color: Colors.red),
                title: Text(
                  'تسجيل الخروج',
                  style: TextStyle(color: Colors.red),
                ),
                trailing: Icon(Icons.arrow_forward_ios, size: 18, color: Colors.red),
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
