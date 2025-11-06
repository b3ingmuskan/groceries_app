import 'package:demo/Bar.dart';
import 'package:demo/forgot.dart';
import 'package:demo/register.dart';
import 'package:flutter/material.dart';
import 'scrollview.dart';
import 'list.dart';
import 'CircleAvatar.dart';
import 'Card.dart';
import 'Stack.dart';
import 'Fullstack.dart';
import 'FlutterImages.dart';
import 'BoxD.dart';
import 'RowE.dart';
import 'Bar.dart';
import 'Login.dart';
import 'Reel.dart';
import 'phone.dart';
import 'otp.dart';
import 'pages/mainpages.dart';
import 'pages/homepage.dart';
import 'pages/setting.dart';
import 'pages/fav.dart';
import 'cofeeapp/intropage.dart';
import 'cofeeapp/HomePage.dart';
import 'shoe_app/Homepage.dart';
import 'shoe_app/DetailViewPage.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "My Home Page",
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Homepages(),
      //home: Myphone(),
      //initialRoute: 'phone',
      //routes: {'phone': (context) => Myphone(), 'otp': (context) => Myotp()},
    );
  }
}
