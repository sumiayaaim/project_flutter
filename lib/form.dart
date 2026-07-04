import 'package:flutter/material.dart';
import 'package:form_field_validator/form_field_validator.dart';
import 'package:project/call_log.dart';

class Mouse extends StatelessWidget {
  const Mouse({super.key});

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
                  TextButton(onPressed: (){}, child: Text("Create New A Account")),
                  TextButton(onPressed: (){}, child: Text("Forget Password")),
                ],
              ),

               SizedBox(height: 15,),

               ElevatedButton(onPressed: (){
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context){
                  return CallLog();
                }));
               }, child: Text("Sign In"))
          ],
        )
        ),
       ),
    );
  }
}