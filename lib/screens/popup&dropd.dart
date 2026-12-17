import 'package:flutter/material.dart';

class Popupdrop extends StatefulWidget {
  const Popupdrop({super.key});

  @override
  State<Popupdrop> createState() => _PopupdropState();
}

class _PopupdropState extends State<Popupdrop> {
  int item = 0;
  String? ite ;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "This is dropdown and popup",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.indigoAccent,
        actions: [
          // way one
          // PopupMenuButton<String>(
          //   onSelected: (value) {
          //     setState(() {
          //       item = value;
          //       print("slected item is $item");
          //     });
          //   },
          //   itemBuilder: (context) {
          //     return [
          //       PopupMenuItem(
          //         value: "Item One",
          //         child: Text("This is item one"),
          //       ),
          //       PopupMenuItem(
          //         value: "Item Two",
          //         child: Text("This is item two"),
          //       ),
          //       PopupMenuItem(
          //         value: "Item Three",
          //         child: Text("This is item three"),
          //       ),
          //     ];
          //   },
          // )

          // way 2
          PopupMenuButton<int>(
            onSelected: (value) {
              setState(() {
                item = value;
              });
              print("selected item is $item");
            },

            itemBuilder: (context) {
              return [
                for (int i = 1; i < 5; i++)
                  PopupMenuItem(value: i, child: Text("itme no is $i")),
              ];
            },
          ),
        ],
      ),

      body: Column(
        children: [
          Center(
            child: DropdownButton<String>(
              value: ite,
              hint: Text("select gender"),

              onChanged: (value) {
                setState(() {
                  ite = value;
                });

                print(ite);
              },

              items: [
                DropdownMenuItem(
                  value: "male",
                  child: Text("Male"),
                ),

                DropdownMenuItem(
                  value: "female",
                  child: Text("Female"),
                ),

                DropdownMenuItem(
                  value: "other",
                  child: Text("Other"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
