import 'package:flutter/material.dart';
import 'package:one/const/button.dart';
import 'package:one/const/color.dart';

class test extends StatelessWidget {
  const test({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("custom"), centerTitle: true),

      body: Column(
        children: [
          Text(
            "This is red color class",
            style: TextStyle(color: AppColor.col),
          ),
          Text(
            "This is the font weight class",
            style: TextStyle(fontWeight: AppColor.fon),
          ),
          Text(AppColor.str),
          Container(),  
          CustomBtn(
            text: "he",
            borderRadius: 85,
            TextColor: const Color.fromARGB(255, 11, 7, 255),
            backgroundColor: Colors.lime,
            borderside: Colors.red,
          ),
        ],
      ),
    );
  }
}

