import 'package:flutter/material.dart';
import 'second_page.dart';
import 'home_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget{
  final String name = "Produk Pertama";
  final int price = 30000000;
  final String imgUrl = 'https://picsum.photos/id/1/200/300';
  final String description = "Deskripsi Produk";

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/',
      routes: {
        '/': (context) => HomePage(
          name:name, price:price, imgUrl:imgUrl
        ),
        '/second': (context) => SecondPage(
          name: name,
          price: price,
          imgUrl: imgUrl,
          description: description,
        ),
      },
    );
  }
}