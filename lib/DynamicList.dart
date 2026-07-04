import 'package:flutter/material.dart';

class Dynamiclist extends StatefulWidget {
  const Dynamiclist({super.key});

  @override
  State<Dynamiclist> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<Dynamiclist> {
  @override
  var cars = [
    {
      "name" : "Civic",
      "model" : "C5",
      "color" : "Black",
      "price" : "100,00,000",
      "image" : "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQiKW8i8j6E9fNUoz7Ec6OgLoSlt5nhwHl0J5Bbwvnj_Pol3UuEqjBoZUo&s=10",
    },
    {
      "name" : "Land Cruiser",
      "model" : "L5",
      "color" : "White",
      "price" : "500,00,000",
      "image" : "https://png.pngtree.com/png-clipart/20240824/original/pngtree-high-resolution-image-of-a-blue-lamborghini-aventador-clipart-png-image_15834533.png",
    },
    {
      "name" : "Mustang Shelby",
      "model" : "M5",
      "color" : "Black",
      "price" : "100,000,000",
      "image" : "https://png.pngtree.com/png-vector/20240528/ourmid/pngtree-ford-shelby-gt350-png-image_12538609.png",
    },
    {
      "name" : "BMW",
      "model" : "M5",
      "color" : "Black",
      "price" : "400,00,000",
      "image" : "https://png.pngtree.com/png-vector/20250513/ourmid/pngtree-sleek-dark-gray-bmw-sedan-ideal-for-luxury-car-advertisements-png-image_16239846.png",
    },
    {
      "name" : "Porshe",
      "model" : "P5",
      "color" : "Black",
      "price" : "100,000,000",
      "image" : "https://png.pngtree.com/png-clipart/20240824/original/pngtree-high-resolution-image-of-a-blue-lamborghini-aventador-clipart-png-image_15834533.png",
    },
    {
      "name" : "Buggati",
      "model" : "B5",
      "color" : "Red",
      "price" : "600,000,000",
      "image" : "https://png.pngtree.com/png-vector/20240616/ourlarge/pngtree-made-a-bugatti-car-red-colour-3d-animation-and-transparent-background-png-image_12780834.png",
    },
    {
      "name" : "Lamborghini",
      "model" : "L5",
      "color" : "Blue",
      "price" : "400,000,000",
      "image" : "https://png.pngtree.com/png-clipart/20240824/original/pngtree-high-resolution-image-of-a-blue-lamborghini-aventador-clipart-png-image_15834533.png",
    }
  ];

  @override
  Widget build(BuildContext context) {
return Scaffold(
  appBar: AppBar(
    title: Text("Cars"),
    centerTitle: true,
    foregroundColor: Colors.white,
    backgroundColor: Colors.black,
  ),
  body: Center(
    child: ListView.builder(
      itemCount: cars.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: EdgeInsets.all(10),
          child: ListTile(
            title: Text('${cars[index]['name']}'),
            subtitle: Text('${cars[index]['color']}'),
            leading: Image.network('${cars[index]['image']}'),
            trailing: Text('${cars[index]['price']}'),
            // trailing: Icon(Icons.delete, color: Colors.red),
          ),
        );
      },
    ),
  ),
);
  }
}