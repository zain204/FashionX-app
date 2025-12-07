import 'package:fashion_store/ui%20pages/drwaer%20pages/mans%20types/mansshirts.dart';
import 'package:fashion_store/ui%20pages/drwaer%20pages/mans%20types/mansshoes.dart';
import 'package:fashion_store/ui%20pages/drwaer%20pages/mans%20types/manssweatshirts.dart';
import 'package:fashion_store/ui%20pages/drwaer%20pages/mans%20types/manstrousers.dart';
import 'package:fashion_store/ui%20pages/drwaer%20pages/mans%20types/manswatches.dart';
import 'package:flutter/material.dart';

class Menscollection extends StatelessWidget {
  const Menscollection({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
           Padding(
          padding: const EdgeInsets.only(left: 20),
          child: Text("Find Your Perfect \nMen’s Outfit",style: TextStyle(fontSize: 35,fontWeight: FontWeight.bold),),
        ),
          Padding(
            padding: const EdgeInsets.only(top: 0),
            child: GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Manstrousers()));
              },
              child: Card(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 200,
                      width: double.infinity,
                      child: Image.asset("assets/images/trousers.jpg",fit: BoxFit.cover,)),
                    Padding(
                      padding: const EdgeInsets.only(left: 20),
                      child: Text("jeans",style: TextStyle(fontSize: 35,fontWeight: FontWeight.w500),),
                    )
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 20),
            child: GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Manstrousers()));
              },
              child: Card(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 200,
                      width: double.infinity,
                      child: Image.asset("assets/images/trousers.jpg",fit: BoxFit.cover,)),
                    Padding(
                      padding: const EdgeInsets.only(left: 20),
                      child: Text("trouser",style: TextStyle(fontSize: 35,fontWeight: FontWeight.w500),),
                    )
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 20),
            child: GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Mansshirts()));
              },
              child: Card(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 200,
                      width: double.infinity,
                      child: Image.asset("assets/images/mansshirtss.jpeg",fit: BoxFit.cover,)),
                    Padding(
                      padding: const EdgeInsets.only(left: 20),
                      child: Text("shirts",style: TextStyle(fontSize: 35,fontWeight: FontWeight.w500),),
                    )
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 20),
            child: GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Manssweatshirts()));
              },
              child: Card(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 200,
                      width: double.infinity,
                      child: Image.asset("assets/images/trousers.jpg",fit: BoxFit.cover,)),
                    Padding(
                      padding: const EdgeInsets.only(left: 20.0),
                      child: Text("sweat shirts",style: TextStyle(fontSize: 35,fontWeight: FontWeight.w500),),
                    )
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 20),
            child: GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Manswatches()));
              },
              child: Card(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 200,
                      width: double.infinity,
                      child: Image.asset("assets/images/trousers.jpg",fit: BoxFit.cover,)),
                    Padding(
                      padding: const EdgeInsets.only(left: 20),
                      child: Text("watches",style: TextStyle(fontSize: 35,fontWeight: FontWeight.w500),),
                    )
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 20),
            child: GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Mansshoes()));
              },
              child: Card(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 200,
                      width: double.infinity,
                      child: Image.asset("assets/images/shoess.jpg",fit: BoxFit.cover,)),
                    Padding(
                      padding: const EdgeInsets.only(left: 20.0),
                      child: Text("shoes",style: TextStyle(fontSize: 35,fontWeight: FontWeight.w500),),
                    )
                  ],
                ),
              ),
            ),
          ),
      
          
        ],
      ),
    );
  }
}