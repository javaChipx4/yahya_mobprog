import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yahya_mobprog/widgets/custom_info.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

// empty -> fallback, asset, or network image
String _imageFor(int i) {
  if (i % 3 == 0) return '';
  if (i % 3 == 1) return 'assets/images/avatar.jpg';
  return 'https://picsum.photos/id/${i + 10}/100';
}

class _NotificationScreenState extends State<NotificationScreen> {
  // 20 notifications
  final List<Map<String, String>> notifications = List.generate(
    20,
    (index) => {
      'name': 'User ${index + 1}',
      'post': 'Sample Post ${index + 1}',
      'description': 'User ${index + 1} reacted to your post.',
      'image': _imageFor(index),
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
              CustomInfo(
                name: notifications[index]['name']!,
                post: notifications[index]['post']!,
                description: notifications[index]['description']!,
                image: notifications[index]['image'],
              ),
              const Divider(),
            ],
          );
        },
      ),
    );
  }
}