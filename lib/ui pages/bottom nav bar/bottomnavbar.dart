import 'package:fashion_store/ui%20pages/cartscreen/cartscreen.dart';
import 'package:fashion_store/ui%20pages/favouritescreen/favouritescreen.dart';
import 'package:fashion_store/ui%20pages/home%20screen/homescreen.dart';
import 'package:fashion_store/ui%20pages/setting%20screen/settingsscreen.dart';
import 'package:flutter/material.dart';

class Bottomnav extends StatefulWidget {
  const Bottomnav({super.key});

  @override
  State<Bottomnav> createState() => _BottomnavState();
}

class _BottomnavState extends State<Bottomnav> {
  int currentindex = 0;
    List<Widget>pages=[
      Homescreen(),
      Favouritescreen(),
      Cartscreen(),
      Settingsscreen()
    ];
  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
     

      bottomNavigationBar: BottomNavigationBar(
        items: [BottomNavigationBarItem(icon: Icon(Icons.home),label:"Home" ),
        BottomNavigationBarItem(icon: Icon(Icons.favorite),label: "Favourites"),
        BottomNavigationBarItem(icon: Icon(Icons.shopping_cart),label: "Cart"),
        BottomNavigationBarItem(icon: Icon(Icons.settings),label: "settings"),
        ],
        currentIndex: currentindex,
        onTap: (value){
         setState(() {
           currentindex=value;
         });
        }
        ,
        backgroundColor: const Color.fromARGB(255, 233, 140, 140),
        selectedItemColor: Colors.grey,
        unselectedItemColor: Colors.black,
        
        ),
        body: IndexedStack(
          children: pages,
          index: currentindex,
        ),
    ) ;
  }
}
