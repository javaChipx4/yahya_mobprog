import 'package:flutter/material.dart';
import 'package:yahya_mobprog/constants.dart';
import 'package:yahya_mobprog/screens/detail_screen.dart';
import 'package:yahya_mobprog/widgets/custom_info.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

// empty -> person icon, asset, or network image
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
    return Material(
      color: Colors.white,
      child: ListView.builder(
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final item = notifications[index];
          return Column(
            children: [
              CustomInfo(
                name: item['name']!,
                post: item['post']!,
                description: item['description']!,
                image: item['image'],
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailScreen(
                        userName: item['name']!,
                        profileImage: item['image'],
                        postContent: item['post']!,
                        date: 'Dec 9, 2026',
                        numOfLikes: 0,
                        imagePath: 'assets/images/iron_man.jpg',
                      ),
                    ),
                  );
                },
              ),
              const Divider(),
            ],
          );
        },
      ),
    );
  }
}
