import 'package:flutter/material.dart';
import 'package:one/screens/test.dart';

class Listview extends StatefulWidget {
  const Listview({super.key, required List<FlutterLogo> children});

  @override
  State<Listview> createState() => _ListviewState();
}

class _ListviewState extends State<Listview> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        
        children :[
          ListTile(
            leading: CircleAvatar(backgroundImage: AssetImage("Lib/assets/Images/scr.png"),),
            title:Text("this is the title"),
            subtitle:Text("this is the subtitle"),
            trailing: Icon(Icons.done),
            
          ),
           ListTile(
            leading: CircleAvatar(backgroundImage: AssetImage("Lib/assets/Images/scr.png"),),
            title:Text("this is the title"),
            subtitle:Text("this is the subtitle"),
            trailing: Icon(Icons.done),
            
          ),
           ListTile(
            leading: CircleAvatar(backgroundImage: AssetImage("Lib/assets/Images/scr.png"),),
            title:Text("this is the title"),
            subtitle:Text("this is the subtitle"),
            trailing: Icon(Icons.done),
            
          )
          
        ]
       
      ),
    );
  }
}