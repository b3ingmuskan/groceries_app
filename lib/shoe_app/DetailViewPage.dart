import 'package:flutter/material.dart';

class Detailviewpage extends StatelessWidget {
  Detailviewpage({super.key});

  var arrIndex = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      backgroundColor: Colors.grey.shade100,
      body: ListWheelScrollView(
        itemExtent: 600,
        children: arrIndex
            .map(
              (value) => Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  child: Image.asset(
                    'assets/images/redshoe.jpg',
                    height: 600,
                    width: 800,
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}
