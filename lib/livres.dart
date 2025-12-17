import 'package:_9503502/book/bookInfo.dart';
import 'package:_9503502/details/details.dart';
import 'package:flutter/material.dart';

class Livres extends StatefulWidget {
  const Livres({super.key});

  @override
  State<Livres> createState() => _LivresState();
}

class _LivresState extends State<Livres> {

  List<BookInfo> books = [
    BookInfo("basketball", "livre pour apprendre le basket", "https://m.media-amazon.com/images/I/51U2MT9aPgL._AC_UF1000,1000_QL80_.jpg"),
    BookInfo("Scorer", "livre pour apprendre a jouer au foot", "https://m.media-amazon.com/images/I/61zFpHgH1FL._AC_UF1000,1000_QL80_.jpg"),
    BookInfo("Baseball", "livre pour apprendre le baseball", "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSXcyadaGdBGAUdstLl6B8Jge3OOXdvz7CBAQ&s"),
    BookInfo("Handball", "livre pour apprendre le handball", "https://as1.ftcdn.net/v2/jpg/02/36/19/46/1000_F_236194660_fiOAzAnxt1iYjB6gTkUG1E2RTiychc4C.jpg"),
    BookInfo("badminton", "livre pour apprendre le badminton", "https://t3.ftcdn.net/jpg/03/10/62/12/360_F_310621281_foEqKBGtGlNWFQRePgdF5BpLOFyTsnzO.jpg"),
    BookInfo("Judo", "livre pour apprendre le judo", "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSrm67LdG-gzsxWQIiheC5LVROkG5bk96_2Mw&s"),
    BookInfo("Boxe", "livre pour apprendre la boxe", "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRsQf0bSQnz4Gxp03QXTLGG2dX1qWZPsy6h1A&s"),
    BookInfo("Manga", "livre pour apprendre a dessiner des mangas", "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRJbtlOndnxBBDE_XGe8Ky4wbWU6mFy1ReKWw&s"),
    BookInfo("Aviation", "livre pour apprendre l'aviation", "https://www.shutterstock.com/image-vector/airplane-cloud-blue-passport-luggage-600nw-2305845281.jpg"),
    BookInfo("Teleportation", "livre pour apprendre la teleportation", "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRxYfJbG7ddEpEOaczVtzGnBJSvy6c2bMzbqw&s"),

  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Bibliotheque"),
        centerTitle: true,
        backgroundColor: Colors.red,
      ),

      body: ListView.builder(
        itemCount: books.length,
        itemBuilder:  (context, etagere) {
        return InkWell(
          onTap: () {
            Navigator.of(context).push(MaterialPageRoute(builder: (context) => Details(livre: books[etagere])));
          },
          child: Card(
            elevation: 10,
            color: const Color.fromARGB(255, 235, 47, 34),
            child: ListTile(
              hoverColor: Colors.blue,
              leading: Image.network(books[etagere].image),
              title: Text(books[etagere].nom),
              subtitle: Text(books[etagere].description),
            ),
          ),
        );
      }),
      backgroundColor:Colors.red,
    );
  }
}