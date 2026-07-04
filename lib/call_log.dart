import 'package:flutter/material.dart';

class CallLog extends StatelessWidget {
  const CallLog({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
        children: [
          SizedBox(height: 5,),
          ListTile(
            leading: CircleAvatar(
              radius: 30,
              backgroundImage: AssetImage("images/Mens.jpg"),
            ),
            title: Text("Ali Ahmed"),
            subtitle: Text("Missed Call"),
            trailing: Icon(Icons.missed_video_call),
            tileColor: Colors.black12,
          ),
          SizedBox(height: 5,),
                ListTile(
            leading: CircleAvatar(
              radius: 30,
              backgroundImage: AssetImage("images/Men1.jpg"),
            ),
            title: Text("Ali Ahmed"),
            subtitle: Text("Missed Call"),
            trailing: Icon(Icons.missed_video_call),
            tileColor: Colors.black26,
          ),
        ],
      );

  }
}












