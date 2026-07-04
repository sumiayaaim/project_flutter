import 'package:flutter/material.dart';

class TableUI extends StatelessWidget {
  const TableUI({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Appbar"),
      ),
       body: SizedBox(
        width: double.infinity,
        child: DataTable(
          columns:[
            DataColumn(label: Text("S NO")),
            DataColumn(label: Text("Student Name")),
            DataColumn(label: Text("City")),
          ],
           rows: [
            DataRow(cells: [
            DataCell(Text("1")),
            DataCell(Text("Wassam")),
            DataCell(Text("Karachi")),
           ]),
             DataRow(cells: [
            DataCell(Text("2")),
            DataCell(Text("Aashir")),
            DataCell(Text("Lahore")),
           ]
           ),
             DataRow(cells: [
            DataCell(Text("3")),
            DataCell(Text("Shoaiz")),
            DataCell(Text("Karachi")),
           ]),
                 DataRow(cells: [
            DataCell(Text("4")),
            DataCell(Text("Hamza")),
            DataCell(Text("Karachi")),
           ]),
           ]),
           
    ),
    );
  }
}