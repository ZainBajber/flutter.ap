import 'package:flutter/material.dart';
import 'dart:math';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage>
    with SingleTickerProviderStateMixin {

  final List<String> notifications = const [
    "تم تحديث التطبيق إلى الإصدار الجديد",
    "لديك رسالة جديدة من الدعم",
    "عرض خاص لفترة محدودة",
    "تذكير: تحقق من حسابك",
    "تم إضافة ميزة جديدة",
  ];

  late AnimationController controller;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    controller.forward();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  // =================================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("الإشعارات"),
        centerTitle: true,
        backgroundColor: Colors.blueGrey[700],
        elevation: 0,
      ),

      backgroundColor: const Color(0xfff2f3f7),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final Animation<double> fade = Tween<double>(begin: 0, end: 1)
              .animate(CurvedAnimation(
            parent: controller,
            curve: Interval(index * .15, 1, curve: Curves.easeIn),
          ));

          final Animation<double> slide = Tween<double>(begin: 40, end: 0)
              .animate(CurvedAnimation(
            parent: controller,
            curve: Interval(index * .12, 1, curve: Curves.easeOutBack),
          ));

          final Animation<double> scale = Tween<double>(begin: 0.9, end: 1)
              .animate(CurvedAnimation(
            parent: controller,
            curve: Interval(index * .12, 1, curve: Curves.elasticOut),
          ));

          return AnimatedBuilder(
            animation: controller,
            builder: (context, child) {
              return Opacity(
                opacity: fade.value,
                child: Transform.translate(
                  offset: Offset(0, slide.value),
                  child: Transform.scale(
                    scale: scale.value,
                    child: _buildNotificationCard(notifications[index]),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  // =================================================================

  Widget _buildNotificationCard(String text) {
    return GestureDetector(
      onTapDown: (_) => setState(() {}),
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("تم فتح الإشعار: $text"),
            backgroundColor: Colors.blueGrey[700],
          ),
        );
      },
      child: AnimatedScale(
        duration: const Duration(milliseconds: 150),
        scale: 1,
        child: Card(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18)),
          elevation: 5,
          shadowColor: Colors.blueGrey.withOpacity(0.2),
          margin: const EdgeInsets.symmetric(vertical: 10),
          child: ListTile(
            contentPadding:
            const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            leading: Transform.scale(
              scale: 1.1,
              child: Icon(Icons.notifications_active,
                  color: Colors.blueGrey[700], size: 32),
            ),
            title: Text(
              text,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.blueGrey,
              ),
            ),
            trailing: Icon(Icons.arrow_forward_ios,
                size: 16, color: Colors.blueGrey[600]),
          ),
        ),
      ),
    );
  }
}
