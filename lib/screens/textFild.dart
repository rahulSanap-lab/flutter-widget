import 'package:flutter/material.dart';

class TextFieldScreen extends StatefulWidget {
  const TextFieldScreen({super.key});

  @override
  State<TextFieldScreen> createState() => _TextFieldScreenState();
}

class _TextFieldScreenState extends State<TextFieldScreen> {
   TextEditingController emailController = TextEditingController();
   TextEditingController passwordController = TextEditingController();

  //  bool showpassword= true ;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [

            TextField(

              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                hintText: 'Enter your email',
                labelText: 'Email',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.mail_lock_outlined),
                suffix: IconButton(
                  onPressed: () => emailController.clear(),
                  icon: Icon(Icons.close),
                ),
              ),
            ),



            SizedBox(height: 10),


            TextField(
              controller: passwordController,
              obscureText: true,
              keyboardType: TextInputType.number,
              obscuringCharacter: '#',
              decoration: InputDecoration(
                hintText: 'Enter your password',
                labelText: 'Password',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.lock),
                suffix: IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.close),
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                print(emailController.text);
              },
              child: Text('Login'),
            ),
          ],
        ),
      ),
    );
  }
}

