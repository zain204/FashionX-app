import 'package:flutter/material.dart';

class Favouriteprovider extends ChangeNotifier {

final List<Map<String,dynamic>> favourites = [];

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