import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(ColectivosApp());
}

class ColectivosApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Colectivos',
      home: HomeScreen(),
    );
  }
}
