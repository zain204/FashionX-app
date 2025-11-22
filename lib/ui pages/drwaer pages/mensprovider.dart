import 'package:flutter/widgets.dart';

class Mensprovider extends ChangeNotifier {
  List<Map<String,dynamic>> mdata = [
    {
     'image' : 'assets/images/mj1.jpeg',
     'text' : 'grey jeans',
    'price': '2000'
   },
   {
     'image' : 'assets/images/mj2.webp',
     'text' : 'blue jeans',
    'price': '2000'
   },
   {
     'image' : 'assets/images/mj3.jpeg',
     'text' : 'blue jeans',
    'price': '2500'
   },
   {
     'image' : 'assets/images/mj4.jpeg',
     'text' : 'black jeans',
    'price': '3000'
   },
   {
     'image' : 'assets/images/mj5.jpeg',
     'text' : 'blue cotton',
    'price': '4000'
   },
   {
     'image' : 'assets/images/mj6.jpeg',
     'text' : 'blue stylish',
    'price': '2000'
   },
   {
     'image' : 'assets/images/mj7.jpeg',
     'text' : 'grey geans',
    'price': '3000'
   },
   {
     'image' : 'assets/images/mj8.jpeg',
     'text' : 'mehroon pent',
    'price': '3500'
   },
   {
     'image' : 'assets/images/mj9.jpeg',
     'text' : 'light blue',
    'price': '2500'
   },
   {
     'image' : 'assets/images/mj10.jpeg',
     'text' : 'stylish black',
    'price': '2200'
   },
   {
     'image' : 'assets/images/mj11.jpg',
     'text' : 'dark blue pents',
    'price': '2900'
   },
   {
     'image' : 'assets/images/mj12.webp',
     'text' : 'dark blalck jeans',
    'price': '2700'
   },
   {
     'image' : 'assets/images/mj13.webp',
     'text' : 'black jeans',
    'price': '2600'
   },
  ];

  final List<Map<String,dynamic>> favourites = [];

   List<Map<String,dynamic>> get products => mdata;
   List<Map<String,dynamic>> get favouritess => favourites;

   void addToFavorites(Map<String, dynamic> product) {
    if (!favourites.contains(product)) {
      favourites.add(product);
      notifyListeners();
    }
  }

  void removeFromFavorites(Map<String, dynamic> product) {
    favourites.remove(product);
    notifyListeners();
  }

}