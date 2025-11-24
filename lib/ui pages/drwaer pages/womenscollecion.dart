import 'package:fashion_store/ui%20pages/drwaer%20pages/womans%20types/womanstrousers.dart';
import 'package:flutter/material.dart';

class Womenscollecion extends StatelessWidget {
  const Womenscollecion({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     
      body: ListView(
        children: [
           Padding(
          padding: const EdgeInsets.only(left: 20),
          child: Text("Find Your Perfect \nWomen’s Outfit",style: TextStyle(fontSize: 35,fontWeight: FontWeight.bold),),
        ),
          Padding(
            padding: const EdgeInsets.only(top: 0),
            child: GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Womanstrousers()));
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
                      child: Text("trousers",style: TextStyle(fontSize: 35,fontWeight: FontWeight.w500),),
                    )
                  ],
                ),
              ),
            ),
          ),
         
          Padding(
            padding: const EdgeInsets.only(top: 20),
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
                    child: Text("shirts",style: TextStyle(fontSize: 35,fontWeight: FontWeight.w500),),
                  )
                ],
              ),
            ),
          ),
     
          Padding(
            padding: const EdgeInsets.only(top: 20),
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
                    child: Text("Bags",style: TextStyle(fontSize: 35,fontWeight: FontWeight.w500),),
                  )
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 20),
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
                    child: Text("shoes",style: TextStyle(fontSize: 35,fontWeight: FontWeight.w500),),
                  )
                ],
              ),
            ),
          ),
      
          
        ],
      ),
    );
  }
}