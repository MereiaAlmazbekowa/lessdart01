// TODO Implement this library.

import 'package:flutter/material.dart';



class Home extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Market"),
    ),
      body: Column(
        children: [Image.network("https://encrypted-tbn0.gstatic/com/images?q=tbn:ANd9GcSt8yXWfmVD23iY3211s3Zda7n1yVvPLFmnzLOcO__0pg&s=10",
        height: 180,
        width: double.infinity,
        fit: contain,
        ),
        SizedBox(height: 20,)

        Row(
          mainAxisAlignment: spaceBetween,
          children: [
            Text("Кроссовки найк"), style: TextStyle(
              frontWight: .bold,
              frontSize: 20
            )),
            Icon(Icons.fovorite, color: Colors.red )
          ],
        )
        SizedBox(height: 10),
        Text("Спортивные беговые кроссовки для тренировок м повседневной жизни"),
        SizedBox(height: 15),
        ],
      ),
    );
  }
}