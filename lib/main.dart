import 'package:flutter/cupertino.dart';
import 'dart:io';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  String isPlatform(){
    if (Platform.isAndroid){
      return "Hello Android";
    }else if (Platform.isIOS){
      return "Hello IOS";
    }else {
      return "Hello Flutter";
    }
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      home: Scaffold(
        body: Center(
          child: conts(),

        ),
      ),
    );
  }

  Widget cont(){
    return Container(
      color: Colors.deepOrangeAccent,
      margin: EdgeInsets.all(12),
      padding: EdgeInsets.all(12),
      child: Text("I am developer"),
    );
  }

  Widget pad(){
    return Padding(
      padding: EdgeInsets.all(12),
      child: Text("Padding"),
    );
  }

  Widget box(){
    return SizedBox(
      height: 100,
    );
  }

  Widget conts(){
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text("1 Flutter", style: TextStyle(
        color: Colors.deepOrangeAccent,
        fontSize: 18,
        fontWeight: FontWeight.bold,
        backgroundColor: Colors.black,
        ),
      ),
      ElevatedButton(
          onPressed: (){

          },
          child: Text("Кнопка"),
      ),
      Text("2 UX/UI"),
      Text("3 Backend"),
      Text.rich(
        TextSpan(
          style: TextStyle(color: Colors.black),
          children: [
            TextSpan(text: "4 FrontEnd "),
            TextSpan(text: "5 FrontEnd " , style: TextStyle( color: Colors.red)),
            TextSpan(text: "6 FrontEnd \n"),
            TextSpan(text: "7 FrontEnd \n"),
          ]
        )
      ),
      box(),
      Image.network(
          "https://i.pinimg.com/1200x/0f/63/83/0f6383c6355d35d2bb80c005ffd47663.jpg",
      ),
      Image(
        image: AssetImage("assets/images/Sm1le.png"
        ),
        width: 100,
        height: 100,
      ),
    ],
  );
  }

  Widget row(){
    return Row(
      children: [
        Text("1"),
        Text("2"),
        Text("3"),
        Text("4"),
      ],
    );
  }

}
