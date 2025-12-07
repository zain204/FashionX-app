import 'package:flutter/material.dart';

class Mansweatshirtsprovider extends ChangeNotifier {
  List<Map<String,dynamic>> msweatshirts = [
    {
     'image' : 'assets/images/manssweatshirts/msweat1.webp',
     'text' : 'grey jeans',
    'price': '2000'
   },
   {
     'image' : 'assets/images/manssweatshirts/msweat2.webp',
     'text' : 'blue jeans',
    'price': '2000'
   },
   {
     'image' : 'assets/images/manssweatshirts/msweat3.jpg',
     'text' : 'blue jeans',
    'price': '2500'
   },
   {
     'image' : 'assets/images/manssweatshirts/msweat4.jpg',
     'text' : 'black jeans',
    'price': '3000'
   },
   {
     'image' : 'assets/images/manssweatshirts/msweat5.jpg',
     'text' : 'blue cotton',
    'price': '4000'
   },
   {
     'image' : 'assets/images/manssweatshirts/msweat6.jpeg',
     'text' : 'blue stylish',
    'price': '2000'
   },
   {
     'image' : 'assets/images/manssweatshirts/msweat7.jpeg',
     'text' : 'grey geans',
    'price': '3000'
   },
   {
     'image' : 'assets/images/manssweatshirts/msweat8.jpeg',
     'text' : 'mehroon pent',
    'price': '3500'
   },
   {
     'image' : 'assets/images/manssweatshirts/msweat9.jpg',
     'text' : 'light blue',
    'price': '2500'
   },
   {
     'image' : 'assets/images/manssweatshirts/msweat10.webp',
     'text' : 'stylish black',
    'price': '2200'
   },
   {
     'image' : 'assets/images/manssweatshirts/msweat11.webp',
     'text' : 'dark blue pents',
    'price': '2900'
   },
   {
     'image' : 'assets/images/manssweatshirts/msweat12.webp',
     'text' : 'dark blalck jeans',
    'price': '2700'
   },
   {
     'image' : 'assets/images/manssweatshirts/msweat13.webp',
     'text' : 'black jeans',
    'price': '2600'
   },
  ];

  List<Map<String,dynamic>> get products => msweatshirts;
}