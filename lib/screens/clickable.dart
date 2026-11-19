import 'package:flutter/material.dart';

class Clickable extends StatefulWidget {
  const Clickable({super.key});

  @override
  State<Clickable> createState() => _ClickableState();
}

class _ClickableState extends State<Clickable> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:Text( "Clikable"),
        centerTitle: true,
      ),
      body: Column(
        children: [
        // gesturedecter 
        GestureDetector(
          onTap: () {
            print("This is GestureDectecotr");
          },
          child: Text("this is GestureDectector"),
        ),

        // inkwell
        InkWell(
          onTap: () {
            print("this is inkwelll");
          },
          child: Text("This is INkWell"),
        )

        ],
      ),
    );
  }
}