import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:iti_fl_dat2/profile_page.dart';

void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp (
      debugShowCheckedModeBanner: false,
      home: ProfilePage(),
    );
  }
}