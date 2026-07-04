import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:project/tabbar.dart';

class Alerts extends StatelessWidget {
  const Alerts({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Alert"),
      ),
      body:
      Center(
        child: Column(
          children: [
            ElevatedButton(
              onPressed:(){
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Amount Tranfered Successfull"),
                    duration: Duration(seconds: 2),
                    backgroundColor: Colors.blueGrey,
                    ),
                );
              },
               child: const Text("Show SnakeBar"),
            ),
               
            //BottomSheet
ElevatedButton(
  onPressed: () {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SizedBox(
          height: 150,
          child: Center(
            child: Text("This is Bottom Sheet"),
          ),
        ); // SizedBox
      },
    );
  },
  child: const Text("Show Bottom Sheet"),
), // ElevatedButton

//Toast
ElevatedButton(
  onPressed: showToast,
  child: Text("Toast Button"),
), // ElevatedButton

            AlertDialog(
              title: Text("Warning!"),
              content: Text("Are Yor Sure Want To Delete this File"),
              actions: [
                TextButton(onPressed: (){
                  Navigator.push(
                    context,
                   MaterialPageRoute(
                    builder: (context) {
                      return Tabbar();
                    },
                    ),
                   );
                }, child: Text("Cancel")
                ),
                ElevatedButton(onPressed: (){}, child: Text("Delete")),
              ],
            ),
          ]
        ),
      ),
    );
  }
}

void showToast(){
  Fluttertoast.showToast(msg: "This Is A Tostes ");
}