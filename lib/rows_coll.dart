import 'package:flutter/material.dart';

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return
      Column(
        children: [
          Container(
            //margin: EdgeInsets.all(20),
            margin: EdgeInsets.only(top: 20),
            // margin: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
            padding: EdgeInsets.all(40),
            child: Text("This is a Body", style: TextStyle(color: Colors.cyan),),
            color: Colors.blueAccent,
            width: 200,
            height: 100,
          ),
          Container(
            //margin: EdgeInsets.all(20),
            margin: EdgeInsets.only(top: 20),
            // margin: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
            padding: EdgeInsets.all(40),
            child: Text("This is a Body2", style: TextStyle(color: const Color.fromARGB(255, 239, 123, 243)),),
            color: const Color.fromARGB(255, 43, 247, 53),
            width: 200,
            height: 100,
          ),
          Container(
            //margin: EdgeInsets.all(20),
            margin: EdgeInsets.only(top: 20),
            // margin: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
            padding: EdgeInsets.all(40),
            child: Text("This is a Body3", style: TextStyle(color: const Color.fromARGB(255, 250, 247, 93)),),
            color: const Color.fromARGB(255, 136, 195, 243),
            width: 200,
            height: 100,
          ),
          Container(
            //margin: EdgeInsets.all(20),
            margin: EdgeInsets.only(top: 20),
            // margin: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
            padding: EdgeInsets.all(40),
            child: Text("This is a Body 4", style: TextStyle(color: const Color.fromARGB(255, 173, 35, 35)),),
            color: Colors.blueAccent,
            width: 200,
            height: 100,
          ),
          Container(
            //margin: EdgeInsets.all(20),
            margin: EdgeInsets.only(top: 20),
            // margin: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
            padding: EdgeInsets.all(40),
            child: Text("This is a Body 5", style: TextStyle(color: const Color.fromARGB(255, 23, 243, 159)),),
            color: const Color.fromARGB(255, 112, 153, 223),
            width: 200,
            height: 100,
          ),
        ],
      );
  }
}