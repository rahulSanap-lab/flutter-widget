import 'package:flutter/material.dart';
import 'package:one/screens/test.dart';

class validation extends StatefulWidget {
  const validation({super.key});

  @override
  State<validation> createState() => _validationState();
}

TextEditingController Phone = TextEditingController();
TextEditingController email = TextEditingController();
TextEditingController password = TextEditingController();
TextEditingController name = TextEditingController();
final formkey= GlobalKey<FormState>();


class _validationState extends State<validation> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Validation",style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: const Color(0xFF697BDB),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Form(
          key: formkey,
          child: Column(
            children: [
              Name(),
              SizedBox(height: 10,),
           phone(),
           SizedBox(height: 10,),
           Email(),
           SizedBox(height: 10,),
           Password(),
           SizedBox(height: 10,),
           Btn()
          
          
          
            ],
          ),
        ),
      ) ,
    );
  }
Widget phone (){
  return TextFormField(
    validator: (value) {
      if (value == null || value.isEmpty){
        return "Please Enter Your Phone";
      }
      else if (int.tryParse(value)==null){
        return "Enter only numbers" ;
      }


      else if(value.length < 11 ){
        return "Insert Minimum 10 digit";
      }
      return null ;
    },
     controller:Phone ,
    decoration: InputDecoration(
      hintText: " Enter Phone No",
      labelText: "phone",
      suffixIcon: Icon(Icons.phone),
      border: OutlineInputBorder(borderRadius:BorderRadius.circular(10))
    ),
  );
}

Widget Name (){
  return TextFormField(
    validator: (value) {
      if (value == null || value.isEmpty){
        return "Please Enter Your Name";
      }
      return null ;
    },
     controller:name ,
    decoration: InputDecoration(
      hintText: " Enter name",
      labelText: "name",
      suffixIcon: null,
      border: OutlineInputBorder(borderRadius:BorderRadius.circular(10))
    ),
  );
}

Widget Email (){
  return TextFormField(
    validator: (value) {
      if (value == null || value.isEmpty){
        return "Please Enter Your Email";
      }
      if(!value.contains("@")){
        return "Invalid email addres" ;
      }
      return null ;
    },
     controller:email ,
    decoration: InputDecoration(
      hintText: " Enter Phone Email",
      labelText: "Email",
      suffixIcon: Icon(Icons.email),
      border: OutlineInputBorder(borderRadius:BorderRadius.circular(10))
    ),
  );
}

Widget Password (){
  return TextFormField(
    validator: (value) {
      if (value == null || value.isEmpty){
        return "Please Enter Your Password";
      }
      return null ;
    },
     controller: password,
     obscureText: true,
    decoration: InputDecoration(
      hintText: " Enter Phone Password",
      labelText: "Password",
      suffixIcon: Icon(Icons.remove_red_eye_outlined),
      border: OutlineInputBorder(borderRadius:BorderRadius.circular(10))
    ),
  );
}

Widget Btn (){
  return OutlinedButton(onPressed: (){
  if(formkey.currentState!.validate()){
    print("Name is: ${name.text}");
       print("phone is ${Phone.text}");
    print("Email is ${email.text}");
    print("Passwoed is ${password.text}");

    name.clear();
    Phone.clear();
    email.clear();
    password.clear();
  }

  }, child: Text("Login"),);
}
}