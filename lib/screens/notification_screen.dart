import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yahya_mobprog/widgets/notification_widget.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  // 20 notifications
  final List<Map<String, String>> notifications = List.generate(
    20,
    (index) => {
      'name': 'User ${index + 1}',
      'post': 'Sample Post ${index + 1}',
      'description': 'User ${index + 1} reacted to your post.',
    },
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.builder(
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          return Column(
            children: [
              NotificationWidget(
                name: notifications[index]['name']!,
                post: notifications[index]['post']!,
                description: notifications[index]['description']!,
              ),
              const Divider(),
            ],
          );
        },
      ),
    );
  }
}