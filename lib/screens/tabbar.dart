
import 'package:flutter/material.dart';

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
            style: TextStyle(color: Colors.white),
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
                  PopupMenuItem(value: "one", child: Text("Setting")),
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
            Center(child: Text("This is the Status screen")),
            Center(child: Text("This is the Call screen")),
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
