import 'package:fashion_store/ui%20pages/bottom%20nav%20bar/bottomnavbar.dart';
import 'package:fashion_store/ui%20pages/home%20screen/homescreen.dart';
import 'package:flutter/material.dart';

class Signin extends StatelessWidget {
  const Signin({super.key});

  @override
  Widget build(BuildContext context) {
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
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.lock),
                    hintText: "password",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20))),),
              ),
              SizedBox(height: 10,),
              ElevatedButton(onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Bottomnav()));
              }, child: Text("sign in"))
              ],
            ),
          ),
        ],
      ),
    );
  }
}