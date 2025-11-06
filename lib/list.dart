import 'package:flutter/material.dart';

class List extends StatelessWidget {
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
      'kalki',
      'shalu',
      'Ram',
    ];
    return Scaffold(
      appBar: AppBar(title: Text('Flutter'), backgroundColor: Colors.redAccent),
      body: ListView.separated(
        itemBuilder: (context, index) {
          return ListTile(
            leading: Text('${index + 1}'),
            title: Text(arrNames[index]),
            subtitle: Text('Number'),
            trailing: Icon(Icons.add),
          );
        },
        itemCount: arrNames.length,
        separatorBuilder: (context, index) {
          return Divider(height: 20, thickness: 1);
        },
      ),
    );
  }
}
