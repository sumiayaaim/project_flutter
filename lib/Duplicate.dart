import 'package:flutter/material.dart';

class Duplicate extends StatelessWidget {
  const Duplicate({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      ),
      body: Container(
       width: double.infinity,
       height: double.infinity,
       margin: EdgeInsets.only(left: 16, right: 16),
       child: Form(child: Column(
        children: [
         Container(width: double.infinity,
         height: 200,
         child: Image.network("https://static.vecteezy.com/system/resources/previews/019/552/601/non_2x/sign-up-icon-signup-square-box-on-transparent-background-free-png.png"),
         ),
        ],
       )),
      ),
    );
  }
}