import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/dashboard_screen.dart';


void main() {
  runApp(const APAWApp());
}


class APAWApp extends StatelessWidget {
  const APAWApp({super.key});


  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner: false,

      title: 'APAW Wheelchair',

      theme: AppTheme.lightTheme,

      home: const DashboardScreen(),

    );
  }
} 