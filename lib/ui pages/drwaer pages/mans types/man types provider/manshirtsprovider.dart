import 'package:flutter/material.dart';

class Manshirtsprovider extends ChangeNotifier {
  List<Map<String,dynamic>> mshirtsdata = [
    {
     'image' : 'assets/images/mansshirts/mshirt1.jpg',
     'text' : 'grey jeans',
    'price': '2000'
   },
   {
     'image' : 'assets/images/mansshirts/mshirt2.webp',
     'text' : 'blue jeans',
    'price': '2000'
   },
   {
     'image' : 'assets/images/mansshirts/mshirt3.jpeg',
     'text' : 'blue jeans',
    'price': '2500'
   },
   {
     'image' : 'assets/images/mansshirts/mshirt4.jpeg',
     'text' : 'black jeans',
    'price': '3000'
   },
   {
     'image' : 'assets/images/mansshirts/mshirt5.jpg',
     'text' : 'blue cotton',
    'price': '4000'
   },
   {
     'image' : 'assets/images/mansshirts/mshirt6.jpg',
     'text' : 'blue stylish',
    'price': '2000'
   },
   {
     'image' : 'assets/images/mansshirts/mshirt7.jpeg',
     'text' : 'grey geans',
    'price': '3000'
   },
   {
     'image' : 'assets/images/mansshirts/mshirt8.jpeg',
     'text' : 'mehroon pent',
    'price': '3500'
   },
   {
     'image' : 'assets/images/mansshirts/mshirt9.jpeg',
     'text' : 'light blue',
    'price': '2500'
   },
   {
     'image' : 'assets/images/mansshirts/mshirt10.jpeg',
     'text' : 'stylish black',
    'price': '2200'
   },
   {
     'image' : 'assets/images/mansshirts/mshirt11.webp',
     'text' : 'dark blue pents',
    'price': '2900'
   },
   {
     'image' : 'assets/images/mansshirts/mshirt12.png',
     'text' : 'dark blalck jeans',
    'price': '2700'
   },
   {
     'image' : 'assets/images/mansshirts/mshirt13.webp',
     'text' : 'black jeans',
    'price': '2600'
   },
  ];

  List<Map<String,dynamic>> get products => mshirtsdata;
}