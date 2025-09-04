import 'package:flutter/material.dart';

class CustomMenu extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Text("Mini App", style: TextStyle(color: Colors.white, fontSize: 20)),
          ),
          ListTile(
            title: Text("Home"),
            onTap: () => Navigator.pushReplacementNamed(context, '/home'),
          ),
          ListTile(
            title: Text("Calculadora"),
            onTap: () => Navigator.pushReplacementNamed(context, '/calculator'),
          ),
          ListTile(
            title: Text("Sobre"),
            onTap: () => Navigator.pushReplacementNamed(context, '/about'),
          ),
        ],
      ),
    );
  }
}
