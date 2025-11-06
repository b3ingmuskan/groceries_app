import 'package:flutter/material.dart';

class MyList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var arrNames = [
      'Muskan',
      'Deeksha',
      'Vyom',
      'Rahul',
      'Priya',
      'Sameer',
      'Rao',
      'Kalki',
      'Shalu',
      'Ram',
      'Akhil',
      'Kishan',
    ];

    return Scaffold(
      appBar: AppBar(title: Text('Flutter'), backgroundColor: Colors.redAccent),
      body: ListView.separated(
        itemCount: arrNames.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.blueAccent, // 🟢 circle background color
              child: Text(
                arrNames[index][0], // 🟢 first letter of name
                style: TextStyle(
                  color: Colors.black, // black text inside circle
                  fontWeight: FontWeight.bold,
                  fontSize: 30,
                ),
              ),
            ),
            title: Text(arrNames[index]), // 🟢 full name beside circle
          );
        },
        separatorBuilder: (context, index) {
          return Divider(height: 50, thickness: 2);
        },
      ),
    );
  }
}
