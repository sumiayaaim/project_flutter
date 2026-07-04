import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:form_field_validator/form_field_validator.dart';
import 'package:project/read.dart';

class createUI extends StatefulWidget {
  const createUI({super.key});

  @override
  State<createUI> createState() => _createUIState();
}

class _createUIState extends State<createUI> {

  final TextEditingController Email = TextEditingController();

  Future<void> addCat() async {
  String eEmail = Email.text.trim();

    await formdata.add({
      'Email': eEmail,
    });
  }

    final CollectionReference formdata = FirebaseFirestore.instance.collection('formdata');

  @override
  Widget build(BuildContext context) {
    GlobalKey<FormState> _Fkey = GlobalKey<FormState>();
    return Scaffold(
      appBar: AppBar(
      ),
       body: Container(
        width: double.infinity,
        height: double.infinity,
        // color: Colors.amber,
        margin: EdgeInsets.only(left: 16, right: 16),
        child: Form(child :Column(
          children: [
            Container(width: double.infinity,
            height: 200,
            child:Image.network("https://static.vecteezy.com/system/resources/previews/019/552/601/non_2x/sign-up-icon-signup-square-box-on-transparent-background-free-png.png") ,
            ),
            SizedBox(height: 15,),
            Text("Login", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),),
             SizedBox(height: 15,),
             TextFormField(
                autovalidateMode: AutovalidateMode.onUnfocus,
                validator: MultiValidator(
                  [
                  RequiredValidator(errorText: "Username Is Required"),
                  PatternValidator(r'^[a-z]{3,}$', errorText: "Atleast 3 Character")
                  ]
                ).call,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.black54
                  )
                ),
                label: Text("Username"),
                prefixIcon: Icon(Icons.person, color: Colors.green,)
              ),
             ),

              SizedBox(height: 15,),
              TextFormField(
                controller: Email,
                autovalidateMode: AutovalidateMode.onUnfocus,
                validator: MultiValidator(
                  [
                  RequiredValidator(errorText: "Email is Required"),
                  EmailValidator(errorText: "Email Should Be Valid")
                  ]
                ).call,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.black54
                  )
                ),
                label: Text("Email"),
                prefixIcon: Icon(Icons.person, color: Colors.green,)
              ),
             ),


              SizedBox(height: 15,),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                TextButton(
                  onPressed: () {},
                  child: Text("Create A New Account"),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return ReadCategory();
                        },
                      ),
                    );
                  },
                  child: Text("View Category"),
                ),
              ],
            ),

               SizedBox(height: 15,),
               

              ElevatedButton(
                onPressed: addCat,
                child: Text("Sign In"),
                style: ElevatedButton.styleFrom(
                  // styling here
              ),
            )
          ],
        )
        ),
       ),
    );
  }
}

