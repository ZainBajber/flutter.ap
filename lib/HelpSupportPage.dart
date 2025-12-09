import 'package:flutter/material.dart';
import 'dart:math';

class HelpSupportPage extends StatefulWidget {
  const HelpSupportPage({super.key});

  @override
  State<HelpSupportPage> createState() => _HelpSupportPageState();
}

class _HelpSupportPageState extends State<HelpSupportPage>
    with SingleTickerProviderStateMixin {

  final TextEditingController _messageController = TextEditingController();
  late AnimationController controller;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
        vsync: this, duration: Duration(milliseconds: 1400));

    controller.forward();
  }

  @override
  void dispose() {
    controller.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff2f3f7),
      appBar: AppBar(
        title: const Text("Help & Support"),
        centerTitle: true,
        backgroundColor: Colors.blueGrey[700],
        elevation: 0,
      ),
      body: AnimatedBuilder(
        animation: controller,
        builder: (context, child) {
          final fade = Tween<double>(begin: 0, end: 1)
              .animate(CurvedAnimation(parent: controller, curve: Curves.easeIn));
          final slide = Tween<double>(begin: 30, end: 0)
              .animate(CurvedAnimation(parent: controller, curve: Curves.easeOutBack));

          return Opacity(
            opacity: fade.value,
            child: Transform.translate(
              offset: Offset(0, slide.value),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ===== العنوان =====
                    _buildSectionTitle("الأسئلة الشائعة (FAQ)"),

                    SizedBox(height: 10),

                    _animatedFaqItem(
                      question: "كيف أستخدم التطبيق؟",
                      answer:
                      "التطبيق بسيط جداً، من الصفحة الرئيسية يمكنك التصفح، ومن قسم البحث يمكنك العثور على المحتوى بسرعة.",
                      index: 0,
                    ),
                    _animatedFaqItem(
                      question: "كيف أغير الإعدادات؟",
                      answer:
                      "اضغط على صفحة الإعدادات ثم قم بتغيير الثيم أو اللغة أو أي خيار آخر بسهولة.",
                      index: 1,
                    ),
                    _animatedFaqItem(
                      question: "كيف أتواصل مع الدعم؟",
                      answer:
                      "يمكنك إرسال رسالة مباشرة من الأسفل وسيتواصل فريقنا معك في أقرب وقت.",
                      index: 2,
                    ),

                    SizedBox(height: 25),

                    _buildSectionTitle("تواصل مع الدعم"),

                    SizedBox(height: 10),

                    _animatedMessageField(),

                    SizedBox(height: 30),

                    _buildSectionTitle("نبذة عن التطبيق"),

                    SizedBox(height: 10),

                    _animatedAboutCard(),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ==================== Widgets ====================

  Widget _buildSectionTitle(String text) {
    return ScaleTransition(
      scale: Tween<double>(begin: 0.8, end: 1).animate(
        CurvedAnimation(parent: controller, curve: Curves.elasticOut),
      ),
      child: Text(
        text,
        style: TextStyle(
            fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blueGrey),
      ),
    );
  }

  Widget _animatedFaqItem(
      {required String question, required String answer, required int index}) {
    final fade = Tween<double>(begin: 0, end: 1)
        .animate(CurvedAnimation(parent: controller, curve: Interval(index*0.2, 1, curve: Curves.easeIn)));
    final slide = Tween<double>(begin: 40, end: 0)
        .animate(CurvedAnimation(parent: controller, curve: Interval(index*0.2, 1, curve: Curves.easeOutBack)));

    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return Opacity(
          opacity: fade.value,
          child: Transform.translate(
            offset: Offset(0, slide.value),
            child: Card(
              color: Colors.white,
              elevation: 3,
              margin: EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: ExpansionTile(
                leading: Icon(Icons.help_outline, color: Colors.blueGrey),
                title: Text(
                  question,
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.blueGrey),
                ),
                children: [
                  Padding(
                    padding: EdgeInsets.all(15),
                    child: Text(
                      answer,
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.5,
                        color: Colors.grey[700],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _animatedMessageField() {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        final fade = Tween<double>(begin: 0, end: 1)
            .animate(CurvedAnimation(parent: controller, curve: Curves.easeIn));
        final slide = Tween<double>(begin: 30, end: 0)
            .animate(CurvedAnimation(parent: controller, curve: Curves.easeOutBack));

        return Opacity(
          opacity: fade.value,
          child: Transform.translate(
            offset: Offset(0, slide.value),
            child: Column(
              children: [
                TextField(
                  controller: _messageController,
                  maxLines: 4,
                  decoration: InputDecoration(
                    labelText: "اكتب رسالتك هنا...",
                    labelStyle: TextStyle(color: Colors.grey[700]),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    prefixIcon: Icon(Icons.message_outlined, color: Colors.blueGrey),
                  ),
                ),
                SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_messageController.text.isNotEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("تم إرسال الرسالة للدعم بنجاح"),
                            backgroundColor: Colors.green,
                          ),
                        );
                        _messageController.clear();
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("من فضلك اكتب رسالة أولاً"),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.all(14),
                      backgroundColor: Colors.blueGrey[700],
                    ),
                    child: Text(
                      "إرسال",
                      style: TextStyle(fontSize: 17, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _animatedAboutCard() {
    final fade = Tween<double>(begin: 0, end: 1)
        .animate(CurvedAnimation(parent: controller, curve: Curves.easeIn));
    final slide = Tween<double>(begin: 30, end: 0)
        .animate(CurvedAnimation(parent: controller, curve: Curves.easeOutBack));

    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return Opacity(
          opacity: fade.value,
          child: Transform.translate(
            offset: Offset(0, slide.value),
            child: Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Colors.white,
              ),
              child: Text(
                "هذا التطبيق مصمم لتقديم أفضل تجربة للمستخدم عبر واجهة سهلة "
                    "ومميزات متعددة تشمل البحث السريع، إدارة الحساب، الإعدادات "
                    "والمزيد. هدفنا هو جعل استخدامك للتطبيق بسيطًا وفعالًا.",
                style: TextStyle(
                    fontSize: 16, height: 1.5, color: Colors.black87),
              ),
            ),
          ),
        );
      },
    );
  }
}
