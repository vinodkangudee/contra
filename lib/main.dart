import 'package:contra_todo/view/mission_screen.dart';
import 'package:contra_todo/view/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  await Firebase.initializeApp(
  options: const FirebaseOptions(
    apiKey: "AIzaSyBsRkAeXQFh5lEVV9I-GnLsrEzQPs_IPhw",
    appId: "1:1082174102724:android:de86e879bf465fb35efd91",
    messagingSenderId: "1082174102724",
    projectId: "contra-b1a51",
    storageBucket: "contra-b1a51.firebasestorage.app",
  ),
);
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) { 
    return MaterialApp( 
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
      routes: {
        '/home': (context) => MissionScreen(),
      },
    );
  }
}
