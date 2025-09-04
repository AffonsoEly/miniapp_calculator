import 'package:flutter/material.dart';
import '../components/custom_menu.dart';

class AboutScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Sobre")),
      drawer: CustomMenu(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/logo.png', height: 120),
            SizedBox(height: 20),
            Text("Aplicativo desenvolvido para avaliação de Flutter", style: TextStyle(fontSize: 18)),
            Text("Aluno: Seu Nome Aqui", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
