import 'package:flutter/material.dart';
import 'package:one/screens/ListView.dart';

class drawar extends StatefulWidget {
  const drawar({super.key});

  @override
  State<drawar> createState() => _drawarState();
}

GlobalKey<ScaffoldState> globalKey = GlobalKey<ScaffoldState>();

class _drawarState extends State<drawar> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
   key: globalKey,
   appBar: AppBar(
    
   title: Text("Drawer"),
   leading: IconButton(onPressed: (){
    globalKey.currentState?.openDrawer();
   }, icon:Icon(Icons.menu_book))

   ),

      body: Text("hello"),



      drawer: Drawer(
        child: ListView(
          children: [
            FlutterLogo(size: 100,),
            SizedBox(height: 10,),
            ListTile(
              title: Text("about"),
              leading: Icon(Icons.abc_outlined),
            ),
             ListTile(
              title: Text("Home"),
              leading: Icon(Icons.home_outlined),
            ),

             ListTile(
              title: Text("Dashboard"),
              leading: Icon(Icons.dashboard_customize_outlined),
            )
          ],
        ),
      ),
    );

  }
}