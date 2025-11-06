import 'package:flutter/material.dart';

class MyReel extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    PageController controller = PageController(initialPage: 0);
    List<String> images = [
      'assets/images/box8_image.jpg',
      'assets/images/box6_image.jpg',
      'assets/images/box4_image.jpg',
    ];

    List<Widget> reel = images
        .map(
          (imgPath) => SizedBox.expand(
            child: FittedBox(fit: BoxFit.contain, child: Image.asset(imgPath)),
          ),
        )
        .toList();

    return Scaffold(
      body: Container(
        child: PageView(
          scrollDirection: Axis.vertical,
          children: reel,
          controller: controller,
        ),
      ),
    );
  }
}
