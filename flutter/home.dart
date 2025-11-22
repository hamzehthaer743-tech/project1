import 'package:flutter/material.dart';
import 'package:flutter_one/first_screen.dart';
import 'package:flutter_one/grid_view_screen.dart';
import 'package:flutter_one/list_view_screen.dart';

import 'items_screen.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int selectIndex = 0;
  List<Widget> secreens = [ListViewScreen(), ItemsScreen(), GridViewScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("chats"),
        centerTitle: true,
        backgroundColor: Colors.indigo,
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.indigoAccent),
              child: Text("Navigation"),
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text("Home"),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.person),
              title: Text("Profile"),
              onTap: () {},
            ),
            ExpansionTile(
              leading: Icon(Icons.settings),
              title: Text("Settings"),
              children: [
                ListTile(title: Text("change email"), onTap: () {}),
                ListTile(title: Text("change password"), onTap: () {}),
              ],
            ),
            ListTile(
              leading: Icon(Icons.logout),
              title: Text("Logout"),
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => FirstScreen()),
                );
              },
            ),
          ],
        ),
      ),
      body: Center(child: secreens[selectIndex]),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.indigo,
        selectedItemColor: Colors.white,
        currentIndex: selectIndex,
        onTap: (index) {
          setState(() {
            selectIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: "chats"),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: "list items"),
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_4x4),
            label: "grid items",
          ),
        ],
      ),
    );
  }
}
