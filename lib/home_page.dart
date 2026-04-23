import 'package:flutter/material.dart';

class HomePage extends StatelessWidget{
  final String name;
  final int price;
  final String imgUrl;

  HomePage({
    required this.name,
    required this.price,
    required this.imgUrl
  });
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home Page"),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          Image.network(imgUrl, width:200, height: 300, fit: BoxFit.cover),
          Text(name,
          style: TextStyle(
            fontWeight: .bold,
            fontSize: 16
          ),
          ),
          Text(price.toString(),
          style: TextStyle(
            color: Colors.blueGrey,
            fontSize: 16
          ),
          ),
          SizedBox(height: 20,),
          ElevatedButton(
            child: Text("Lihat Detail",
            style: TextStyle(fontSize: 14),
            ),
            onPressed: () {
              Navigator.pushNamed(context, '/second');
            }
          ),        
        ],
      )
    );
  }
}