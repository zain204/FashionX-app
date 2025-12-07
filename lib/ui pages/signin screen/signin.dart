import 'package:fashion_store/ui%20pages/bottom%20nav%20bar/bottomnavbar.dart';
import 'package:fashion_store/ui%20pages/home%20screen/homescreen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Signin extends StatefulWidget {
  const Signin({super.key});

  @override
  State<Signin> createState() => _SigninState();
}

class _SigninState extends State<Signin> {
  @override
  Widget build(BuildContext context) {
    var emailcontroller = TextEditingController();
    var passwordcontroller = TextEditingController();
     login() async {
  try {
    final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: emailcontroller.text.trim(),
      password: passwordcontroller.text.trim(),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("User logged in successfully"))
    );

    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Bottomnav()));
  } on FirebaseAuthException catch (e) {
    if (e.code == 'user-not-found') {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("No user found, please enter valid email"))
      );
    } else if (e.code == 'wrong-password') {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Wrong password"))
      );
    }
  }
}

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: 
      Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 100),
            child: Column(
              children: [
                Text("Welcome Back!",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold)),
                Text("Sign In to FashionX",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          
         
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                 SizedBox(
                height: 50,
                width: 300,
                child: TextField(
                  controller: emailcontroller,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.email),
                    hintText: "Email",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20))),),
              ),
              SizedBox(height: 10,),
               SizedBox(
                height: 50,
                width: 300,
                child: TextField(
                  controller: passwordcontroller,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.lock),
                    hintText: "password",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20))),),
              ),
              SizedBox(height: 10,),
              ElevatedButton(onPressed: (){
                
                  login();
                
                
              }, child: Text("sign in"))
              ],
            ),
          ),
        ],
      ),
    );
  }
}