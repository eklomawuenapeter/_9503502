import 'package:_9503502/book/bookInfo.dart';
import 'package:_9503502/loginPage.dart';
import 'package:flutter/material.dart';

class Details extends StatelessWidget {
  Details({super.key, required this.livre});
  BookInfo livre;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(livre.nom),
        backgroundColor: Colors.green,
      ),
      body: Column( 
          children: [
            Container(
              height: 350,
              width: 600,
              child: Image.network(livre.image),
            ),
            SizedBox(height: 10,),
            Container(
              height: 50,
              width: 300,
              child: Text(livre.description),
            ),
            SizedBox(height: 10,),
ElevatedButton(onPressed: (){
                Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => LoginPage()));
              }, child: Text("connexion"))
          ],
          
        ),
      backgroundColor: Colors.green,
    );
  }
}