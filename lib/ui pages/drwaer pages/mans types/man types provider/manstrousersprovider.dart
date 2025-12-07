import 'package:flutter/material.dart';

class Manstrousersprovider extends ChangeNotifier {
  List<Map<String,dynamic>> mtrousers = [
    {
     'image' : 'assets/images/trouser1.webp',
     'text' : 'grey jeans',
    'price': '2000'
   },
   {
     'image' : 'assets/images/manstrousers/trouser2.jpg',
     'text' : 'blue jeans',
    'price': '2000'
   },
   {
     'image' : 'assets/images/manstrousers/trouser3.jpg',
     'text' : 'blue jeans',
    'price': '2500'
   },
   {
     'image' : 'assets/images/manstrousers/trouser4.jpg',
     'text' : 'black jeans',
    'price': '3000'
   },
   {
     'image' : 'assets/images/manstrousers/trouser5.jpg',
     'text' : 'blue cotton',
    'price': '4000'
   },
   {
     'image' : 'assets/images/manstrousers/trouser6.webp',
     'text' : 'blue stylish',
    'price': '2000'
   },
   {
     'image' : 'assets/images/manstrousers/trouser7.webp',
     'text' : 'grey geans',
    'price': '3000'
   },
   {
     'image' : 'assets/images/manstrousers/trouser8.jpeg',
     'text' : 'mehroon pent',
    'price': '3500'
   },
   {
     'image' : 'assets/images/manstrousers/trouser9.jpeg',
     'text' : 'light blue',
    'price': '2500'
   },
   {
     'image' : 'assets/images/manstrousers/trouser10.jpeg',
     'text' : 'stylish black',
    'price': '2200'
   },
   {
     'image' : 'assets/images/manstrousers/trouser11.jpeg',
     'text' : 'dark blue pents',
    'price': '2900'
   },
   
  ];

   List<Map<String,dynamic>> get products => mtrousers;

}