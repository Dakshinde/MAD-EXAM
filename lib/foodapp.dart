import 'package:flutter/material.dart';

class FoodApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Food App"), centerTitle: true),
      drawer: Drawer(child: ListView(children: [
        SizedBox(height: 50),
        ListTile(leading: Icon(Icons.person), title: Text("Profile")),
        ListTile(leading: Icon(Icons.logout), title: Text("Logout"), onTap: () => Navigator.pop(context)),
      ])),
      body: Center(child: Text("Welcome!", style: TextStyle(fontSize: 24))), 
    );
  }
}