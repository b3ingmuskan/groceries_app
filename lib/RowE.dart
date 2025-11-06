import 'package:flutter/material.dart';

class RowExpanded extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Flutter'), backgroundColor: Colors.redAccent),
      body: Row(
        children: [
          Expanded(
            flex: 2,
            child: Container(width: 200, height: 200, color: Colors.pink),
          ),
          Expanded(
            flex: 8,
            child: Container(
              width: 200,
              height: 200,
              color: Colors.greenAccent,
            ),
          ),
          Expanded(
            flex: 2,
            child: Container(width: 200, height: 200, color: Colors.pink),
          ),
        ],
      ),
    );
  }
}
