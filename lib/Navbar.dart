import 'package:flutter/material.dart';

class Bottomnavbar extends StatefulWidget {
  const Bottomnavbar({super.key});

  @override
  State<Bottomnavbar> createState() => _BottomnavbarState();
}

class _BottomnavbarState extends State<Bottomnavbar> {
  int _selectedIndex = 0;
  final List<Widget> _pages = [
    Center(child: Text("Home"),),    
    Center(child: Text("About"),),    
    Center(child: Text("Contact"),),    
  ];

  void _onitemTap(int index){
    setState(() {
      _selectedIndex = index;
    });
    }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Navigator Bar"),
      ),

      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onitemTap,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home),label:"Home"),
          BottomNavigationBarItem(icon: Icon(Icons.info),label:"About"),
          BottomNavigationBarItem(icon: Icon(Icons.contact_mail_outlined),label:"Contact"),
        ],
      ),
    );
  }
}