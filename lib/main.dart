import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:imagegallery/firebase_options.dart';
import 'package:imagegallery/firstscreen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(MaterialApp(home: Firstscreen(), debugShowCheckedModeBanner: false));
}
