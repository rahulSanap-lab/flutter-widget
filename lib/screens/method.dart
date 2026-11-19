import 'package:flutter/material.dart';
import 'package:one/const/button.dart';
import 'package:one/const/color.dart';

class PrivateMethod extends StatefulWidget {
  
  const PrivateMethod({super.key});

  @override
  State<PrivateMethod> createState() => _PrivateMethodState();
 
}

class _PrivateMethodState extends State<PrivateMethod> {
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Login"),
        elevation: 5,
        centerTitle: true,
        leading: Icon(Icons.login_outlined),
        actions: [Icon(Icons.close, color: Colors.red)],
        backgroundColor: Colors.blue,
      ),
      body: Center(child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
          SizedBox(height: 20,),
          _Welcome(),
          SizedBox(height: 20,),
        
          _inputsection(),
          SizedBox(height: 10,),
          _inputsectionpas(),
          SizedBox(height: 20,),
        
          _btn(),
          Center(child: _lastText())
        
        
        ]),
      )),
    );
  }

  Widget _Welcome() {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset("lib/assets/Images/scr.png"),
          Text("Welcome Again!",style: TextStyle(fontWeight:FontWeight.bold,fontSize: 22),),
          Text("Login to Continue..",style: TextStyle(color: Colors.grey),)
          // Text
        ],
      ),
    );
  }

Widget _inputsection(){
  return TextField(
    decoration: InputDecoration(
      hintText: "Email",
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      suffixIcon: Icon(Icons.mail)
    ),
  );
}

Widget _inputsectionpas(){
  return TextField(
      obscureText:true,
    decoration: InputDecoration(
      hintText: "Password",
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      suffixIcon: GestureDetector(
      
        child: Icon(Icons.remove_red_eye_outlined),
      ) 
    ),
  );
}

Widget _btn(){
  return Row(
    children: [
      Expanded(child: Container( child:  CustomBtn(text: "login",backgroundColor: AppColor.col,TextColor: Colors.white,borderRadius: 3,borderside:null ,))),
    ],
  );
}

Widget _lastText(){
  return Center(
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
      Text("Don't have an account?",style: TextStyle(),),
      Text("Sign Up",style: TextStyle(color: AppColor.col),)
    ],),
  );
}

}
