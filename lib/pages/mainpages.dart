import 'package:demo/pages/fav.dart';
import 'package:demo/pages/homepage.dart';
import 'package:demo/pages/setting.dart';
import 'package:flutter/material.dart';

class Mainpage extends StatefulWidget {
  const Mainpage({super.key});

  @override
  State<Mainpage> createState() => _MainpageState();
}

class _MainpageState extends State<Mainpage> {
  int SelectedIndex = 0;

  List pages = [Homepage(), Settingpage(), Favpage()];

  void Function(int)? onTap(int index) {
    setState(() {
      SelectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[SelectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        onTap: (value) {
          onTap(value);
        },
        currentIndex: SelectedIndex,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home, color: Colors.black),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings, color: Colors.black),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite, color: Colors.black),
            label: "",
          ),
        ],
      ),
    );
  }
}
