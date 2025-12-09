import 'package:flutter/material.dart';
import 'dart:math';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {

  late AnimationController controller;
  late Animation<double> fade;
  late Animation<double> slide;
  late Animation<double> scale;
  late Animation<double> rotate;

  @override
  void initState() {
    super.initState();

    controller =
        AnimationController(vsync: this, duration: Duration(seconds: 2));

    fade = Tween<double>(begin: 0, end: 1)
        .animate(CurvedAnimation(parent: controller, curve: Curves.easeIn));

    slide = Tween<double>(begin: 70, end: 0).animate(
        CurvedAnimation(parent: controller, curve: Curves.easeOutBack));

    scale = Tween<double>(begin: 0.7, end: 1)
        .animate(CurvedAnimation(parent: controller, curve: Curves.elasticOut));

    rotate = Tween<double>(begin: -0.15, end: 0)
        .animate(CurvedAnimation(parent: controller, curve: Curves.easeOut));

    controller.forward();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  // ======================================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff2f3f7),

      body: AnimatedBuilder(
        animation: controller,
        builder: (context, child) {
          return Opacity(
            opacity: fade.value,
            child: Column(
              children: [

                // ===================== هيدر متحرك =====================
                Transform.translate(
                  offset: Offset(0, slide.value),
                  child: Transform.rotate(
                    angle: rotate.value,
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(vertical: 45, horizontal: 20),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.blueGrey.shade700,
                            Colors.blueGrey.shade500
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(40),
                          bottomRight: Radius.circular(40),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.blueGrey.withOpacity(0.3),
                            offset: Offset(0, 6),
                            blurRadius: 20,
                          )
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            "✨ واجهة التطبيق ✨",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 27,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.right,
                          ),
                          SizedBox(height: 5),
                          Text(
                            "كل شيء يتحرك بسلاسة وانسيابية ✨",
                            style: TextStyle(
                              color: Colors.grey[300],
                              fontSize: 16,
                            ),
                            textAlign: TextAlign.right,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 40),

                // ===================== الكرت الرئيسي =====================
                Transform.translate(
                  offset: Offset(0, slide.value * 0.5),
                  child: Transform.scale(
                    scale: scale.value,
                    child: Container(
                      margin: EdgeInsets.symmetric(horizontal: 25),
                      padding: EdgeInsets.all(25),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 20,
                            offset: Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          // أيقونة مع نبض
                          Transform.scale(
                            scale: 0.9 + sin(controller.value * 3 * pi) * 0.05,
                            child: Icon(
                              Icons.auto_awesome,
                              size: 70,
                              color: Colors.blueGrey[700],
                            ),
                          ),

                          SizedBox(height: 20),

                          Text(
                            "مرحباً بك!",
                            style: TextStyle(
                              fontSize: 26,
                              color: Colors.blueGrey[800],
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 10),

                          Text(
                            "هذه واجهة كاملة بأنميشن احترافي.\n"
                                "كل عنصر يتحرك ويندمج بانسيابية مذهلة.",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 17,
                              color: Colors.blueGrey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

              ],
            ),
          );
        },
      ),
    );
  }
}
