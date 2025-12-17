import 'package:_9503502/livres.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final nom = TextEditingController();
  final password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("LOGIN PAGE"),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Container(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 50,
                width: 200,
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(),
                    left: BorderSide(),
                    bottom: BorderSide(),
                    right: BorderSide(),
                  )
                ),
                child: TextField(
                  controller: nom,
                decoration: InputDecoration(
                  label: Text("Nom"),
                  hintText: "entrer un nom d'utilisateur",
                ),
                ),
              ),
              SizedBox(height: 10,),
              Container(
                height: 50,
                width: 200,
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(),
                    left: BorderSide(),
                    bottom: BorderSide(),
                    right: BorderSide(),
                  )
                ),
                child: TextField(
                  controller: password,
                decoration: InputDecoration(
                  label: Text("password"),
                  hintText: "entrer un mot de passe",
                ),
                ),
              ),
              SizedBox(height: 10,),
              ElevatedButton(onPressed: (){
                Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => Livres()));
              }, child: Text("connexion"))

              
            ],
          ),
        ),

      ),
      backgroundColor: Colors.blue,
    );
  }
}