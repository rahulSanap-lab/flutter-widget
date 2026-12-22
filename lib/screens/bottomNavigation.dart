import 'package:flutter/material.dart';
import 'package:one/screens/test.dart';

class Bottom_navigation extends StatefulWidget {
  const Bottom_navigation({super.key});

  @override
  State<Bottom_navigation> createState() => _Bottom_navigationState();
}

   var index = 0 ;
   

List<dynamic> number = ["index zero", "index one"];

class _Bottom_navigationState extends State<Bottom_navigation> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("bottom navigation bar"),
        backgroundColor: Colors.blue,
      ),
      body: Column(children: [Text("${number[index]}")]),


      bottomNavigationBar: BottomNavigationBar(
        onTap: (value) => setState(() {
          index = value;
        }),

        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.done), label: "done"),
        ],
      ),
    );
  }
}
