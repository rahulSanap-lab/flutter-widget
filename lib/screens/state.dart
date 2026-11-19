import 'package:flutter/material.dart';

class state_app extends StatefulWidget {

  
  state_app({super.key});

  @override
  State<state_app> createState() => _state_appState();
}

class _state_appState extends State<state_app> {
  var count = 0;
   
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
       children: [
        Row(
           children: [ElevatedButton(onPressed: () {
          setState(() {
            count++ ;
          });
        }, child: Text("add")),

        ElevatedButton(onPressed: () {
          setState(() {
            count-- ;
          });
        }, child: Text("sub")),

        ElevatedButton(onPressed: () {
          setState(() {
            count = 0 ;
          });
        }, child: Text("reset")),

  


       ],
        ),
        Text("$count"),
        ],
      ),
    );
  }
}
