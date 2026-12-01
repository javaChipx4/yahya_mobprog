import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yahya_mobprog/constants.dart';
import 'package:yahya_mobprog/screens/home_screen.dart';
import 'package:yahya_mobprog/screens/newsfeed_screen.dart';
import 'package:yahya_mobprog/screens/notification_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(412, 715),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Facebook Clone App',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: fbPrimary),
            useMaterial3: true,
          ),
          initialRoute: '/home',
          routes: {
            '/home': (context) => const HomeScreen(),
            '/newsfeed': (context) => const NewsfeedScreen(),
            '/notifications': (context) => const NotificationScreen(),
          },
        );
      },
    );
  }
}