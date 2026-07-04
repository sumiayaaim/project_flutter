// import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'package:project/DynamicList.dart';
import 'package:project/Navbar.dart';
import 'package:project/alert.dart';
import 'package:project/create.dart';
import 'package:project/firebase_options.dart';
import 'package:project/form.dart';
import 'package:project/gridview.dart';
import 'package:project/read.dart';
import 'package:project/tabbar.dart';
import 'package:project/table.dart';
import 'package:project/user_profile.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase before running the app
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
    DevicePreview(
      enabled: !kReleaseMode,
      builder: (context) => MyApp(), // Wrap your app
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      home: const createUI(),
    );
  }
}

// void main(){
//   runApp(
//     MaterialApp(
//       // home: Text("Hello World",
//       // style: TextStyle(
//       //   color: Colors.blue,
//       //   fontStyle: FontStyle.italic,
//       //   fontSize: 200
//       // ),
      
//       // ),
      
//              debugShowCheckedModeBanner: false,
//              home: Scaffold(
//               appBar: AppBar(
//                 title: Text("Apple"),
//                 centerTitle: true,
//                 backgroundColor: Colors.amberAccent,
//                 // leading: Icon(Icons.menu),
//                 actions: [
//                   IconButton(onPressed: (){
//                     print("Your Clicked Login Buttons");
//                   }, icon: Icon(Icons.message))
//         ],
//       ),
//       drawer: Drawer(
//         child: ListView(
//           children: [
//             UserAccountsDrawerHeader(
//               accountName: Text("Bilawal Abbasi"),
//                accountEmail: Text("Abcde32@gmail.com"),
//                currentAccountPicture: CircleAvatar(
//                 child: Text("MI"),
//                ),
//                ),
//                ListTile(
//                 leading: Icon(Icons.settings),
//                 title: Text("Settings"),
//                 subtitle: Text("Change Your Setting"),
//                 trailing: Icon(Icons.arrow_forward),
//                ),
//                ListTile(
//                 leading: Icon(Icons.settings),
//                 title: Text("Settings"),
//                 subtitle: Text("Change Your Setting"),
//                 trailing: Icon(Icons.arrow_forward),
//                ),
//                ListTile(
//                 leading: Icon(Icons.settings),
//                 title: Text("Settings"),
//                 subtitle: Text("Change Your Setting"),
//                 trailing: Icon(Icons.arrow_forward),
//                ),
//                ListTile(
//                 leading: Icon(Icons.settings),
//                 title: Text("Settings"),
//                 subtitle: Text("Change Your Setting"),
//                 trailing: Icon(Icons.arrow_forward),
//                )
//           ],
//         ),
//       ),
      
      // body:  
      // Column(
      //   children: [
      //     Container(
      //       //margin: EdgeInsets.all(20),
      //       margin: EdgeInsets.only(top: 20),
      //       // margin: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
      //       padding: EdgeInsets.all(40),
      //       child: Text("This is a Body", style: TextStyle(color: Colors.cyan),),
      //       color: Colors.blueAccent,
      //       width: 200,
      //       height: 100,
      //     ),
      //     Container(
      //       //margin: EdgeInsets.all(20),
      //       margin: EdgeInsets.only(top: 20),
      //       // margin: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
      //       padding: EdgeInsets.all(40),
      //       child: Text("This is a Body2", style: TextStyle(color: const Color.fromARGB(255, 239, 123, 243)),),
      //       color: const Color.fromARGB(255, 43, 247, 53),
      //       width: 200,
      //       height: 100,
      //     ),
      //     Container(
      //       //margin: EdgeInsets.all(20),
      //       margin: EdgeInsets.only(top: 20),
      //       // margin: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
      //       padding: EdgeInsets.all(40),
      //       child: Text("This is a Body3", style: TextStyle(color: const Color.fromARGB(255, 250, 247, 93)),),
      //       color: const Color.fromARGB(255, 136, 195, 243),
      //       width: 200,
      //       height: 100,
      //     ),
      //     Container(
      //       //margin: EdgeInsets.all(20),
      //       margin: EdgeInsets.only(top: 20),
      //       // margin: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
      //       padding: EdgeInsets.all(40),
      //       child: Text("This is a Body 4", style: TextStyle(color: const Color.fromARGB(255, 173, 35, 35)),),
      //       color: Colors.blueAccent,
      //       width: 200,
      //       height: 100,
      //     ),
      //     Container(
      //       //margin: EdgeInsets.all(20),
      //       margin: EdgeInsets.only(top: 20),
      //       // margin: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
      //       padding: EdgeInsets.all(40),
      //       child: Text("This is a Body 5", style: TextStyle(color: const Color.fromARGB(255, 23, 243, 159)),),
      //       color: const Color.fromARGB(255, 112, 153, 223),
      //       width: 200,
      //       height: 100,
      //     ),
      //   ],
      // ),

      // GridView.count(crossAxisCount: 3,
      //  padding: EdgeInsets.only(top: 10, left: 10.),
      //  crossAxisSpacing: 5,
      //  mainAxisSpacing: 40,
      //  children: [
      //   Container(
      //     color: Colors.red[200],
      //     child: Image.network("https://alpinerings.com/cdn/shop/articles/cover.jpg?v=1648040822"),
      //   ),
      //       Container(
      //     color: Colors.red[200],
      //     child: Image.network("https://cdn.searchenginejournal.com/wp-content/uploads/2019/07/the-essential-guide-to-using-images-legally-online.png"),
      //   ),
      //       Container(
      //     color: Colors.red[200],
      //   ),
      //       Container(
      //     color: Colors.red[200],
      //   ),
      //      Container(
      //     color: Colors.red[200],
      //   ),
      //  ],
      //  )

//       ListView(
//         children: [
//           SizedBox(height: 5,),
//           ListTile(
//             leading: CircleAvatar(
//               radius: 30,
//               backgroundImage: AssetImage("images/Mens.jpg"),
//             ),
//             title: Text("Ali Ahmed"),
//             subtitle: Text("Missed Call"),
//             trailing: Icon(Icons.missed_video_call),
//             tileColor: Colors.black12,
//           ),
//           SizedBox(height: 5,),
//                 ListTile(
//             leading: CircleAvatar(
//               radius: 30,
//               backgroundImage: AssetImage("images/Men1.jpg"),
//             ),
//             title: Text("Ali Ahmed"),
//             subtitle: Text("Missed Call"),
//             trailing: Icon(Icons.missed_video_call),
//             tileColor: Colors.black26,
//           ),
//         ],
//       )
//     ),
//      )
//   );
// }