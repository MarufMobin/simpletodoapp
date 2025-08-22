import 'package:flutter/material.dart';
import 'package:simpletodoapp/ui/screens/splash_screen.dart';

class TaskManagementApp extends StatelessWidget{
  const TaskManagementApp({super.key});
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      home: SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}