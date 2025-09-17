// file: lib/main.dart

import 'package:flutter/material.dart';
import 'screens/cat_list_screen.dart';

void main() {
  // ทำให้แน่ใจว่า Widget ทั้งหมดถูกเตรียมพร้อมก่อนเริ่มแอป
  // โดยเฉพาะสำหรับการใช้งานฐานข้อมูล
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cat Store',
      theme: ThemeData(
        primarySwatch: Colors.brown,
      ),
      home: CatListScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}