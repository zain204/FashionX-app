import 'package:fashion_store/ui%20pages/bottom%20nav%20bar/bottomnavbar.dart';
import 'package:fashion_store/ui%20pages/signin%20screen/signin.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Signup extends StatelessWidget {
  const Signup({super.key});

  @override
  Widget build(BuildContext context) {
    var namecontroller = TextEditingController();
    var emailcontroller = TextEditingController();
    var passwordcontroller = TextEditingController();
    registeruser() async {
  try {
    final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: emailcontroller.text.trim(),
      password: passwordcontroller.text.trim(),
    );

    
    await credential.user!.updateDisplayName(namecontroller.text.trim());

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => Bottomnav()),
    );

  } on FirebaseAuthException catch (e) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(e.message.toString())));
  }
}

    
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 100),
              child: Text("Join FashionX Today",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold)),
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
                  controller: namecontroller,
                  decoration: InputDecoration(
                    prefixIcon:Icon(Icons.person) ,
                    hintText: "name",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20))),),
              ),
                    SizedBox(height: 10,),
              SizedBox(
                height: 50,
                width: 300,
                child: TextField(
                  controller:emailcontroller ,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.email),
                    hintText: "Email",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20))),),
              ),
                     SizedBox(height: 10,),
              SizedBox(
                width: 300,
                height: 50,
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
                      registeruser();
                    }, child: Text("Sign up")),
                     SizedBox(height: 5,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Already have an account?"),
                        SizedBox(width: 8,),
                        InkWell(
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context)=>Signin()));
                          },
                          child: Text("sign in",style: TextStyle(color: Colors.blue),),
                        ),
                      ],
                    )
              ],
            ),
          ),
        ],
      ),
    );
  }
}