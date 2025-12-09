import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:true_chat/UserOnBoradingScreens/get_started_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  Firebase.initializeApp();
  runApp(TrueChat());
}

class TrueChat extends StatelessWidget {
  const TrueChat({super.key});

  @override
  Widget build(BuildContext context) {
    
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: GetStartedScreen());
  }
}
