import 'package:flutter/material.dart';

class Manshoesprovider extends ChangeNotifier{
  List<Map<String,dynamic>> mshoesdata = [
    {
     'image' : 'assets/images/mansshoes/mshoes1.jpg',
     'text' : 'grey jeans',
    'price': '2000'
   },
   {
     'image' : 'assets/images/mansshoes/mshoes2.webp',
     'text' : 'blue jeans',
    'price': '2000'
   },
   {
     'image' : 'assets/images/mansshoes/mshoes3.jpeg',
     'text' : 'blue jeans',
    'price': '2500'
   },
   {
     'image' : 'assets/images/mansshoes/mshoes4.jpeg',
     'text' : 'black jeans',
    'price': '3000'
   },
   {
     'image' : 'assets/images/mansshoes/mshoes5.jpeg',
     'text' : 'blue cotton',
    'price': '4000'
   },
   {
     'image' : 'assets/images/mansshoes/mshoes6.jpeg',
     'text' : 'blue stylish',
    'price': '2000'
   },
   {
     'image' : 'assets/images/mansshoes/mshoes7.jpeg',
     'text' : 'grey geans',
    'price': '3000'
   },
   {
     'image' : 'assets/images/mansshoes/mshoes8.jpg',
     'text' : 'mehroon pent',
    'price': '3500'
   },
   {
     'image' : 'assets/images/mansshoes/mshoes9.jpg',
     'text' : 'light blue',
    'price': '2500'
   },
   {
     'image' : 'assets/images/mansshoes/mshoes10.jpg',
     'text' : 'stylish black',
    'price': '2200'
   },
   {
     'image' : 'assets/images/mansshoes/mshoes11.jpg',
     'text' : 'dark blue pents',
    'price': '2900'
   },
   {
     'image' : 'assets/images/mansshoes/mshoes12.webp',
     'text' : 'dark blalck jeans',
    'price': '2700'
   },
   {
     'image' : 'assets/images/mansshoes/mshoes13.webp',
     'text' : 'black jeans',
    'price': '2600'
   },
    {
     'image' : 'assets/images/mansshoes/mshoes14.webp',
     'text' : 'black jeans',
    'price': '2600'
   },
    {
     'image' : 'assets/images/mansshoes/mshoes15.webp',
     'text' : 'black jeans',
    'price': '2600'
   },
    {
     'image' : 'assets/images/mansshoes/mshoes16.webp',
     'text' : 'black jeans',
    'price': '2600'
   },
  ];

    List<Map<String,dynamic>> get products => mshoesdata;

}