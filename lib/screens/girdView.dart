import 'package:flutter/material.dart';

class grid extends StatefulWidget {
  const grid({super.key});

  @override
  State<grid> createState() => _gridState();
}

class _gridState extends State<grid> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Expanded(
          //   child: GridView.count(
          //     crossAxisCount: 2 ,
          //     mainAxisSpacing: 10,
          //     crossAxisSpacing: 10,
          //     children: [
          //       Image.asset("lib/assets/Images/main.png",fit: BoxFit.cover,),
          //       Image.asset("lib/assets/Images/scr.png",fit :BoxFit.cover),
          //        Image.asset("lib/assets/Images/main.png",fit: BoxFit.cover,),
          //       Image.asset("lib/assets/Images/scr.png",fit :BoxFit.cover),
          //        Image.asset("lib/assets/Images/main.png",fit: BoxFit.cover,),
          //       Image.asset("lib/assets/Images/scr.png",fit :BoxFit.cover)

            Expanded(
              child: GridView.extent(
                maxCrossAxisExtent: 100
                ,
                children: [
                   Image.asset("lib/assets/Images/main.png",fit: BoxFit.cover,),
                  Image.asset("lib/assets/Images/scr.png",fit :BoxFit.cover),
                   Image.asset("lib/assets/Images/main.png",fit: BoxFit.cover,),
                  Image.asset("lib/assets/Images/scr.png",fit :BoxFit.cover),
                   Image.asset("lib/assets/Images/main.png",fit: BoxFit.cover,),
                  Image.asset("lib/assets/Images/scr.png",fit :BoxFit.cover), Image.asset("lib/assets/Images/main.png",fit: BoxFit.cover,),
                  Image.asset("lib/assets/Images/scr.png",fit :BoxFit.cover)
                ],),
            )
            
              ],
              
              
              
              ),
          );
  }
}