import 'package:flutter/material.dart';

class UserProfile extends StatefulWidget {
  const UserProfile({super.key});

  @override
  State<UserProfile> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<UserProfile> {
  var user = {"name" : "ali", "age" : 22, "city" : "karachi", "desig" : "Software Engineer" };
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home : Scaffold(
        appBar: AppBar(
          title: Text("${user['name']}\'s profile"),
          centerTitle: true,
          backgroundColor: Colors.black87,
          foregroundColor: Colors.white70,
        ),
        body: Center(
          child: Column(
            children: [
              Text("user details"),
              Image.asset("images/Men1.jpg",
              width: 200,
              height: 200,
              fit: BoxFit.cover,),
              Text("${user['age']}"),
              Text("${user['city']}"),
              Text("${user['desig']}"),
             ],
          ),
        ),
      )
    );
  }
}