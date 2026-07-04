import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:project/UpdateEmail.dart';

class ReadCategory extends StatefulWidget {
  const ReadCategory({super.key});

  @override
  State<ReadCategory> createState() => _ReadCategoryState();
}

class _ReadCategoryState extends State<ReadCategory> {
  final CollectionReference formdata = FirebaseFirestore.instance.collection('formdata');

  void deleteformdata(String id){
    formdata.doc(id).delete();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Record Deleted Succefully"),
        duration: Duration(seconds: 5),
        backgroundColor: Colors.cyanAccent,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Emails"),
        centerTitle: true,
        foregroundColor: Colors.white,
        backgroundColor: Colors.black,
      ),
      body: Center(
        child: StreamBuilder(
          stream: formdata.snapshots(),
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              var catData = snapshot.data!.docs;

              return ListView.builder(
                itemCount: catData.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(catData[index]['Email']),
                    // trailing: Icon(Icons.delete, color: Colors.red),
                    // trailing: IconButton(
                    // onPressed: () => deleteformdata(catData[index].id),
                    // icon: Icon(Icons.delete, color: Colors.redAccent)
                    // ),
                    trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                    
                      // Update Button
                      IconButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) {
                                return UpdateEmail(
                                  id: catData[index].id,
                                  email: catData[index]['Email'],
                                );
                              },
                            ),
                          );
                        },
                        icon:Icon(
                          Icons.edit,
                          color: Colors.blue,
                        ),
                      ),

                      // Delete Button
                      IconButton(
                        onPressed: () => deleteformdata(catData[index].id),
                        icon: const Icon(
                          Icons.delete,
                          color: Colors.redAccent,
                        ),
                      ),
                    ],
                  ),
                  );
                },
              );
            } else {
              return CircularProgressIndicator();
            }
          },
        ),
      ),
    );
  }
}