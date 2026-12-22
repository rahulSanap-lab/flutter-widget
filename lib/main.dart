 



 import 'package:flutter/material.dart';
import 'package:one/screens/bottomNavigation.dart';
import 'package:one/screens/dateTimePicker.dart';
import 'package:one/screens/drawar.dart';
import 'package:one/screens/formValidation.dart';
import 'package:one/screens/girdView.dart';
import 'package:one/screens/listView.dart';
import 'package:one/screens/clickable.dart';
import 'package:one/screens/listviewBuilder.dart';
import 'package:one/screens/method.dart';
import 'package:one/screens/responsive.dart';
import 'package:one/screens/state.dart';
import 'package:one/screens/tabbar.dart';
import 'package:one/screens/test.dart';
import 'package:one/screens/textFild.dart';

void main(){
  runApp(myapp());
 }

 class myapp extends StatefulWidget {
  const myapp({super.key});
  @override
  State<myapp> createState() => _myappState();
}

class _myappState extends State<myapp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:Datetimepicker()
      
    );
  }
}