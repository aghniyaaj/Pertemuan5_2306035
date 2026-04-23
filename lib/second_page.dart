import 'package:flutter/material.dart';

class SecondPage extends StatelessWidget {
  final String name;
  final int price;
  final String imgUrl;
  final String description;

  // construction
  const SecondPage({
    required this.name,
    required this.price,
    required this.imgUrl,
    required this.description
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Halaman Kedua",
        style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.pink,
      ),
      body: Column(
        children: [
          Image.network(
            imgUrl,
            width: double.infinity,
            height: 300,
            fit: BoxFit.cover,
          ),
          Text(name, style: TextStyle(fontSize: 24, fontWeight: .bold)),
          Text(price.toString(), style: TextStyle(fontSize: 20, color: Colors.blue)),
          Text(description, style: TextStyle(fontSize: 15)),
        ],
      )
    );
  }
}