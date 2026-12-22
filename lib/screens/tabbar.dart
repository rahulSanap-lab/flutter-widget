
import 'package:flutter/material.dart';
import 'package:one/const/color.dart';

class Tabbar extends StatelessWidget {
  const Tabbar({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          leading: Icon(Icons.phone, color: Colors.white),
          title: Text(
            "Whats App",
            style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),
          ),
          backgroundColor: Colors.green,
          centerTitle: true,
          actions: [
            PopupMenuButton<String>(
              onSelected: (value) {
                print(value);
              },
              itemBuilder: (context) {
                return [
                  PopupMenuItem(value: "one", child: Row(children: [Text("Setting"), SizedBox(width: 10),Icon(Icons.settings,size: 20,)],)),
                  PopupMenuItem(value: "two", child: Text("Profile")),
                  PopupMenuItem(value: "three", child: Text("Account")),
                ];
              },
            ),
          ],
          bottom: TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.black,
            indicatorColor: Colors.blue,
            
            tabs: [
              Tab(text: "Chat"),
              Tab(text: "Status"),
              Tab(text: "Call"),
            ],
          ),
        ),

        body: TabBarView(
          children: [
            Center(child: chat(),),
            Center(child: status()),
            Center(child: Call()),
          ],
        ),
      ),
    );
  }
}

Widget chat(){
  return Column(
    children: [
      FlutterLogo(),
      Text("This is the child screen")
    ],
  );
}


Widget status(){
  return Column(
    children: [
      FlutterLogo(),
   Text("this is the status page")
    ]
  );

}


Widget Call(){
  return Center(
    child: Column(
      children: [
        FlutterLogo(),
     Text("this is the Call page",style: TextStyle(color:AppColor.col),)
      ],
    ),
  );

}
