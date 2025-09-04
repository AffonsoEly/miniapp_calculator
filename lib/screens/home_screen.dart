import 'package:flutter/material.dart';
import '../components/custom_menu.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home")),
      drawer: CustomMenu(),
      body: Center(
        child: Image.asset('assets/logo.png', height: 150),
      ),
    );
  }
}
