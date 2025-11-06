import 'package:demo/shoe_app/DetailViewPage.dart';
import 'package:flutter/material.dart';

class Homepages extends StatelessWidget {
  Homepages({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        bottomNavigationBar: BottomNavigationBar(
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home, color: Colors.black),
              label: "",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.search, color: Colors.black),
              label: "",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.card_travel, color: Colors.black),
              label: "",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite, color: Colors.black),
              label: "",
            ),
          ],
        ),
        backgroundColor: Colors.grey.shade100,
        body: Padding(
          padding: const EdgeInsets.all(25),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        height: 70,
                        width: 70,
                        color: Colors.white54,
                        child: Image.asset('assets/images/menu.png'),
                      ),
                    ),
                    Spacer(),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        height: 70,
                        width: 70,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.black.withOpacity(0.8),
                          image: DecorationImage(
                            fit: BoxFit.fill,
                            image: AssetImage('assets/images/black.jpeg'),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Text('Our', style: TextStyle(fontSize: 30)),
                Text(
                  'Products',
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        height: 50,
                        width: 330,
                        color: Colors.grey.shade300,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 10, right: 10),
                          child: Row(
                            children: [
                              Icon(Icons.search),
                              SizedBox(width: 13),
                              Expanded(
                                child: TextFormField(
                                  decoration: InputDecoration(
                                    border: InputBorder.none,
                                    label: Text(
                                      'Search Products',
                                      style: TextStyle(fontSize: 18),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Spacer(),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        height: 50,
                        width: 50,
                        color: Colors.white54,
                        child: Image.asset('assets/images/menu.png'),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Container(
                  height: 60,
                  width: double.maxFinite,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      Container(
                        child: Row(
                          children: [
                            Container(
                              height: 60,
                              width: 60,

                              child: Image.asset(
                                'assets/images/sneakers1.jpeg',
                                fit: BoxFit.cover,
                              ),
                            ),
                            Text(
                              'Sneakers',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        height: 70,
                        width: 170,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.black, width: 4),
                          borderRadius: BorderRadius.circular(13),
                        ),
                      ),
                      SizedBox(width: 20),

                      Container(
                        child: Row(
                          children: [
                            Container(
                              height: 60,
                              width: 60,

                              child: Image.asset(
                                'assets/images/watch.jpeg',
                                fit: BoxFit.cover,
                              ),
                            ),
                            Text(
                              'Watch',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        height: 70,
                        width: 170,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.black, width: 4),
                          borderRadius: BorderRadius.circular(13),
                        ),
                      ),
                      SizedBox(width: 20),

                      Container(
                        child: Row(
                          children: [
                            Container(
                              height: 60,
                              width: 60,

                              child: Image.asset(
                                'assets/images/sweater2.jpeg',
                                fit: BoxFit.cover,
                              ),
                            ),
                            Text(
                              'Sweater',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        height: 70,
                        width: 170,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.black, width: 4),
                          borderRadius: BorderRadius.circular(13),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 40),
                Container(
                  height: 350,
                  width: double.maxFinite,
                  //color: Colors.grey,
                  child: ListView.builder(
                    itemCount: 3,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Detailviewpage(),
                            ),
                          );
                        },
                        child: Container(
                          margin: EdgeInsets.only(right: 20),
                          height: 350,
                          width: 250,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.favorite_outline,
                                color: Colors.black,
                                size: 50,
                              ),
                              Stack(
                                children: [
                                  Container(
                                    margin: EdgeInsets.only(left: 50, top: 30),
                                    height: 120,
                                    width: 120,
                                  ),
                                  Image.asset(
                                    'assets/images/sneakershome.jpeg',
                                    height: 300,
                                    width: 350,
                                  ),
                                  Text(
                                    'Sneakers You Must Buy!!',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  child: Image.asset(
                    'assets/images/sweater2.jpeg',
                    height: 380,
                    width: 450,
                  ),
                ),
                Container(
                  child: Image.asset(
                    'assets/images/watch.jpeg',
                    height: 380,
                    width: 450,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
