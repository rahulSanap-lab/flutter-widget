import 'package:flutter/material.dart';

class Responsive extends StatefulWidget {
  const Responsive({super.key});

  @override
  State<Responsive> createState() => _ResponsiveState();
}

class _ResponsiveState extends State<Responsive> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
   body:  Column(
      children: [

     Expanded(
      flex: 1,
       child: Container(
        width: double.infinity,
        color: Colors.green,
        child: Text(""),
       ),
     ),
//  Spacer(),
       Flexible(
        // fit: FlexFit.tight,
         child: Container(
          width: double.infinity,
          color: Colors.red,
          child: Text(""),
          // height: 100,
         ),
       ),





      ],
    ),
    ) ;
  }
}