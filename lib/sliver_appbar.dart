import 'package:flutter/material.dart';

class SliverAppbar extends StatelessWidget {
  const SliverAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        drawer: Drawer(),
        body: CustomScrollView(
          slivers: [
            SliverAppBar(
              floating: true,
              pinned: true,
              flexibleSpace: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    bottomRight: Radius.circular(40),
                    bottomLeft: Radius.circular(40),
                  ),
                  gradient: LinearGradient(
                    colors: [Colors.pink, Colors.purpleAccent],
                  ),
                ),
              ),
              expandedHeight: 170,
              centerTitle: true,
              backgroundColor: Colors.white,
              actions: [Icon(Icons.search, size: 34, color: Colors.black)],
              title: Text(
                'Sliver Appbar',
                style: TextStyle(fontSize: 28, fontFamily: 'Myjd'),
              ),
            ),
            SliverPadding(padding: EdgeInsets.only(top: 80)),
            SliverToBoxAdapter(child: Image.asset('assets/images/bike.jpg')),
            SliverToBoxAdapter(
              child: Image.asset('assets/images/studygirl.jpg'),
            ),
            SliverToBoxAdapter(child: Image.asset('assets/images/girl.jpg')),
          ],
        ),
      ),
    );
  }
}
