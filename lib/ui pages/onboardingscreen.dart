import 'package:fashion_store/ui%20pages/signupscreen/signup.dart';
import 'package:flutter/material.dart';

class Onboardingscreen extends StatelessWidget {
  const Onboardingscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.only(top: 180,left: 20),
          child: Column(
            
            children: [
              Text("Welcome!",style: TextStyle(fontSize: 40,fontWeight: FontWeight.bold),),
              Text("To Fashion Store",style: TextStyle(fontSize: 40,fontWeight: FontWeight.bold)),
              SizedBox(height: 100,),
              Text('Step into style with FashionX.\nShop clothes, shoes, watches, and \nbags all in one simple app.',style: TextStyle(fontSize: 20,fontWeight: FontWeight.w500,),textAlign: TextAlign.center,)
            ],
          ),
        ),
      ) ,
      floatingActionButton: SizedBox(
        
        height: 50,
        width: 300,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue
          ),
          onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>Signup()));
        }, child: Text("Get Started")),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}