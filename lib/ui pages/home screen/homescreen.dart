import 'package:fashion_store/ui%20pages/drwaer%20pages/childcollection.dart';
import 'package:fashion_store/ui%20pages/drwaer%20pages/menscollection.dart';
import 'package:fashion_store/ui%20pages/drwaer%20pages/womenscollecion.dart';
import 'package:flutter/material.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    List news = [
        {
        'img':'assets/images/newss.png'
      },
      {
        'img':'assets/images/dress.png'
      },
      {
        'img':'assets/images/newss.png'
      }
    ];
    List sales = [
      {
        'img':'assets/images/sale.png'
      },
      {
        'img':'assets/images/features.png'
      },
      {
        'img':'assets/images/sale.png'
      }
      ];
      
    return Scaffold(
      

       drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              
              child: Center(child: Text('Menu',style: TextStyle(fontSize: 40),))),
            ListTile(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Menscollection()));
              },
              leading: Icon(Icons.male),
              title: Text('Mens collection'),
            ),
            ListTile(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Womenscollecion()));
              },
              leading:  Icon(Icons.female),
              title: Text('womens collection'),
            ),
            ListTile(
              onTap: () {
                 Navigator.push(context, MaterialPageRoute(builder: (context)=>Childcollection()));
              },
              leading:  Icon(Icons.child_care),
              title: Text('Childs collection'),
            )
          ],
        ),
      ), 

      appBar: AppBar(
        title: Text('FashionX'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Icon(Icons.filter),
          )
        ],
      ),
      
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(top: 10),
          child: Column(
            children: [
           
              Container(
              height: 232,
              decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage('assets/images/header.png'))
              ),
              ),
              SizedBox(height: 20,),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 320,
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: "search...",
                        suffixIcon: Icon(Icons.search),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20)
                        )
                      ),
                    ),
                  ),
                  SizedBox(width: 20,),
                  Icon(Icons.filter_2_outlined)
                ],
              ),
              SizedBox(height: 20,),
        
              SizedBox(
                height: 170,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: sales.length,
                  itemBuilder: (context,index){
                            return Container(
                              width: 274,
                              height: 170,
                              decoration: BoxDecoration(
                                image: DecorationImage(image: AssetImage(sales[index]['img']))
                              ),
                            );
                }),
              ),
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: Text('Just Arrived',style: TextStyle(fontSize: 30,fontWeight: FontWeight.w500),),
                  ),
                  Spacer(),
                  Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: Text('View All',style: TextStyle(fontSize: 25,fontWeight: FontWeight.w400),),
                  )
                ],
              ),
              SizedBox(
                height: 150,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: sales.length,
                  itemBuilder: (context,index){
                            return Padding(
                              padding: const EdgeInsets.only(left: 10),
                              child: Container(
                                width: 190,
                                height: 130,
                                decoration: BoxDecoration(
                                  image: DecorationImage(image: AssetImage(news[index]['img']))
                                ),
                              ),
                            );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}