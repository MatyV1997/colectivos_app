import 'package:flutter/material.dart';
import 'lineas_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Colectivos'),
      ),
      body: Center(
        child: ElevatedButton(
          child: Text('Ver líneas'),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => LineasScreen(),
              ),
            );
          },
        ),
      ),
    );
  }
}
