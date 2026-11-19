import 'package:flutter/material.dart';

class builder extends StatefulWidget {
  const builder({super.key});

  @override
  State<builder> createState() => _builderState();
}

class _builderState extends State<builder> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          // Text("heeelo"),
        // Expanded(
        //   child: ListView.builder(
            
        //     itemCount: 10,
        //     itemBuilder:(context,index) {
        //       return Container(
        //         height: 100,
        //         margin: EdgeInsets.all(10),
        //         color: Colors.lime,
        //         child: Text("this is container no ${index + 1}") ,
          
               
        //       );
        //     }
        //     ),
        // )



          //  Alternative of listview builder
         for(int i =1 ; i<11 ; i++)
          Container(
           
            color:Colors.green,
            margin: EdgeInsets.all(15),
            height: 100,
            child: Center(child: Text("this is container no ${i}")),
          )
        ],
      ),
    );
  }
}