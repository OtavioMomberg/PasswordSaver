import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'auth/auth_page.dart';

void main() async {
  // Ensure all the resources being initialized correctly.
  WidgetsFlutterBinding.ensureInitialized();

  // Settings to ensure that the app will only execute in the vertical.
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Password Saver',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const AuthPage(),
    );
  }
}