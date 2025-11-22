import 'package:fashion_store/ui%20pages/drwaer%20pages/mensprovider.dart';
import 'package:fashion_store/ui%20pages/onboardingscreen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MultiProvider(providers: [
     ChangeNotifierProvider(create: (_)=>Mensprovider()),
     ChangeNotifierProvider(create: (_)=>Mensprovider()),
  ],
   child: MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Onboardingscreen(),
    );
  }
}