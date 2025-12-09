import 'package:flutter/material.dart';

class AccountPage extends StatefulWidget {
  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage>
    with SingleTickerProviderStateMixin {

  late AnimationController controller;
  late Animation<double> fade;
  late Animation<double> slide;
  late Animation<double> scale;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
        vsync: this, duration: Duration(milliseconds: 1200));

    fade = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(
      parent: controller,
      curve: Curves.easeIn,
    ));

    slide = Tween<double>(begin: 40, end: 0).animate(CurvedAnimation(
      parent: controller,
      curve: Curves.easeOutBack,
    ));

    scale = Tween<double>(begin: 0.6, end: 1).animate(CurvedAnimation(
      parent: controller,
      curve: Curves.elasticOut,
    ));

    controller.forward();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  // =============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff2f3f7),

      body: AnimatedBuilder(
        animation: controller,
        builder: (context, child) {
          return Opacity(
            opacity: fade.value,
            child: Transform.translate(
              offset: Offset(0, slide.value),
              child: Column(
                children: [

                  // ================== الهيدر ==================
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(vertical: 50),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.blueGrey.shade800,
                          Colors.blueGrey.shade600,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(40),
                        bottomRight: Radius.circular(40),
                      ),
                    ),
                    child: Column(
                      children: [
                        ScaleTransition(
                          scale: scale,
                          child: CircleAvatar(
                            radius: 55,
                            backgroundColor: Colors.white,
                            child: Icon(Icons.person,
                                size: 70, color: Colors.blueGrey[700]),
                          ),
                        ),
                        SizedBox(height: 15),
                        Text(
                          "اسم المستخدم",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text("example@email.com",
                            style: TextStyle(color: Colors.grey[300])),
                        SizedBox(height: 20),
                      ],
                    ),
                  ),

                  SizedBox(height: 20),

                  // ================== عناصر التحكم ==================
                  Expanded(
                    child: ListView(
                      padding: EdgeInsets.symmetric(horizontal: 25),
                      children: [
                        _buildOption(
                          icon: Icons.settings,
                          text: "الإعدادات",
                          onTap: () {},
                        ),
                        _buildOption(
                          icon: Icons.security,
                          text: "الخصوصية والأمان",
                          onTap: () {},
                        ),
                        _buildOption(
                          icon: Icons.info,
                          text: "معلومات الحساب",
                          onTap: () {},
                        ),
                        _buildOption(
                          icon: Icons.logout,
                          text: "تسجيل الخروج",
                          onTap: () {},
                          color: Colors.redAccent,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // =============================================================

  Widget _buildOption({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
    Color? color,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedScale(
        duration: Duration(milliseconds: 200),
        scale: 1,
        child: Container(
          margin: EdgeInsets.symmetric(vertical: 10),
          padding: EdgeInsets.symmetric(vertical: 16, horizontal: 18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Icon(icon, size: 28, color: color ?? Colors.blueGrey[700]),
              SizedBox(width: 15),
              Text(
                text,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: Colors.blueGrey[700],
                ),
              ),
              Spacer(),
              Icon(Icons.arrow_forward_ios,
                  size: 17, color: Colors.blueGrey[400]),
            ],
          ),
        ),
      ),
    );
  }
}
