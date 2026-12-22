import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Datetimepicker extends StatelessWidget {
  const Datetimepicker({super.key});


 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("date and time picker"), centerTitle: true),

      body: Column(
        children: [


          ElevatedButton(
            onPressed: () async {
              DateTime? date = await showDatePicker(
                context: context,

                // firstDate: DateTime(2000),
                // lastDate: DateTime(3000),

                firstDate: DateTime.now().subtract( Duration(days: 365*10)),
                lastDate: DateTime.now().add(Duration(days: 365*30))


              );
              print(date);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
            child: Text("Pick date", style: TextStyle(color: Colors.white)),
          ),

          

          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () async {
              TimeOfDay? time = await
              showTimePicker(context: context, initialTime: TimeOfDay.now());
              print(time);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
            child: Text("Pick Time", style: TextStyle(color: Colors.white)),
          ),




          Flexible(
            child: CupertinoDatePicker(onDateTimeChanged:(date){
              print(date);
            }),
          ),

 CupertinoTimerPicker(onTimerDurationChanged: (time){
  print(time) ;
 })











        ],
      ),
    );
  }
}
