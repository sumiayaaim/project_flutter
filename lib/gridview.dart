import 'package:flutter/material.dart';

class Gridview extends StatelessWidget {
  const Gridview ({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(crossAxisCount: 3,
       padding: EdgeInsets.only(top: 10, left: 10,),
       crossAxisSpacing: 5,
       mainAxisSpacing: 40,
       children: [
        Container(
          color: Colors.red[200],
          child: Image.network("https://alpinerings.com/cdn/shop/articles/cover.jpg?v=1648040822"),
        ),
            Container(
          color: Colors.red[200],
          child: Image.network("https://cdn.searchenginejournal.com/wp-content/uploads/2019/07/the-essential-guide-to-using-images-legally-online.png"),
        ),
            Container(
          color: Colors.red[200],
        ),
            Container(
          color: Colors.red[200],
        ),
           Container(
          color: Colors.red[200],
        ),
       ],
       );
  }
}