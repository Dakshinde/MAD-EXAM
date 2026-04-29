import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Signup extends StatelessWidget {
  String email = '', pass = '';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        TextField(onChanged: (v) => email = v, decoration: InputDecoration(hintText: "New Email")),
        TextField(onChanged: (v) => pass = v, decoration: InputDecoration(hintText: "New Pass")),
        ElevatedButton(onPressed: () async {
          try {
            await FirebaseAuth.instance.createUserWithEmailAndPassword(email: email, password: pass);
            Navigator.pushNamed(context, '/foodapp');
          } catch (e) { print(e); }
        }, child: Text("Register")),
      ]),
    );
  }
}