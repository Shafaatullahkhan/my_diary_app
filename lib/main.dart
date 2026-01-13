import 'package:flutter/material.dart';

import 'package:my_diary_app/Screens/splash_screen.dart';


void main() {
  
  WidgetsFlutterBinding.ensureInitialized();
 
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Diary App',
      
      home: SplashScreen(),
    );
  }
}

