import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  void _changeSelectedNavbar(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  static const List<Widget> _pages = <Widget>[
    Icon(
      Icons.call,
      size: 150,
    ),
    Icon(
      Icons.chat,
      size: 150,
    ),
    Icon(
      Icons.camera,
      size: 150,
    ),
    Icon(
      Icons.add,
      size: 150,
    )
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Bottom Bar"),
        leading: Icon(Icons.whatshot),
        backgroundColor: Colors.black12,
      ),
      body: Center(
        child: _pages.elementAt(_selectedIndex),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'New'),
          BottomNavigationBarItem(icon: Icon(Icons.camera), label: 'camera'),
          BottomNavigationBarItem(icon: Icon(Icons.add), label: 'status')
        ],
        selectedItemColor: Colors.green,
        currentIndex: _selectedIndex,
        onTap: _changeSelectedNavbar,
        unselectedItemColor: Colors.black,
      ),
    );
  }
}
