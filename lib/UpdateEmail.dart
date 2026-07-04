import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:form_field_validator/form_field_validator.dart';
import 'package:project/read.dart';

class UpdateEmail extends StatefulWidget {
  String id;
  String email;

  UpdateEmail({
    required this.id,
    required this.email,
    super.key,
  });

  @override
  State<UpdateEmail> createState() => _UpdateEmailState();
}

class _UpdateEmailState extends State<UpdateEmail> {
  final TextEditingController Email = TextEditingController();

  final CollectionReference formdata = FirebaseFirestore.instance.collection('formdata');

  @override
  void initState() {
    super.initState();
    Email.text = widget.email;
  }

  Future<void> updateEmail() async {
    String eEmail = Email.text.trim();

    await formdata.doc(widget.id).update({
      'Email': eEmail,
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Record Updated Successfully"),
        duration: Duration(seconds: 3),
        backgroundColor: Colors.green,
      ),
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) {
          return ReadCategory();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    GlobalKey<FormState> _Fkey = GlobalKey<FormState>();

    return Scaffold(
      appBar: AppBar(
        title: Text("Update Email"),
        centerTitle: true,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        margin: EdgeInsets.only(left: 16, right: 16),
        child: Form(
          key: _Fkey,
          child: Column(
            children: [
              Container(
                width: double.infinity,
                height: 200,
                child: Image.network(
                  "https://static.vecteezy.com/system/resources/previews/019/552/601/non_2x/sign-up-icon-signup-square-box-on-transparent-background-free-png.png",
                ),
              ),

              SizedBox(height: 15),

              Text(
                "Update Email",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 15),

              TextFormField(
                autovalidateMode: AutovalidateMode.onUnfocus,
                validator: MultiValidator([
                  RequiredValidator(
                    errorText: "Username Is Required",
                  ),
                  PatternValidator(r'^[a-z]{3,}$', errorText: "Atleast 3 Character",)
                ]).call,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.black54,
                    ),
                  ),
                  label: Text("Username"), prefixIcon: Icon(Icons.person, color: Colors.green),
                ),
              ),

              SizedBox(height: 15),

              TextFormField(
                controller: Email,
                autovalidateMode: AutovalidateMode.onUnfocus,
                validator: MultiValidator([
                  RequiredValidator(errorText: "Email is Required"),
                  EmailValidator(errorText: "Email Should Be Valid"),
                ]).call,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.black54,
                    ),
                  ),
                  label: Text("Email"), prefixIcon: Icon(Icons.email, color: Colors.green),
                ),
              ),

              SizedBox(height: 15),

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

              SizedBox(height: 15),

              ElevatedButton(
                onPressed: () {
                  if (_Fkey.currentState!.validate()) {
                    updateEmail();
                  }
                },
                child: Text("Update"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}