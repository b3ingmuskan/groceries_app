import 'package:flutter/material.dart';

class CardWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Flutter'), backgroundColor: Colors.redAccent),
      body: Center(
        child: Card(
          shadowColor: Colors.orange,
          elevation: 20,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text('Muskan', style: TextStyle(fontSize: 25)),
          ),
        ),
      ),
    );
  }
}
