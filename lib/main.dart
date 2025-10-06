import 'package:flutter/material.dart';
import 'package:kindconnect/screen/chat_screen.dart';
import 'package:kindconnect/screen/login_screen.dart';
import 'package:kindconnect/screen/profile_screen.dart';
import 'package:kindconnect/screen/signup_screen.dart';
import 'package:kindconnect/screen/task_screen.dart';
import 'package:kindconnect/screen/volunteer_home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Volunteer App',
      theme: ThemeData(
        primarySwatch: Colors.orange,
      ),
      initialRoute: '/login',
      routes: {
        '/': (context) => const VolunteerHomePage(),
        '/tasks': (context) => const TaskScreen(suggestedTasks: [], currentTasks: [], completedTasks: [],),
        '/profile': (context) => const ProfileScreen(),
        '/signup': (context) => const SignupScreen(),
        '/login': (context) => const LoginScreen(),
        '/chat': (context) => const ChatScreen(),
      },
    );
  }
}
