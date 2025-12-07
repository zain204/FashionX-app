import 'package:fashion_store/firebase_options.dart';
import 'package:fashion_store/splash%20screen/splashscreen.dart';
import 'package:fashion_store/ui%20pages/drwaer%20pages/mans%20types/man%20types%20provider/manshirtsprovider.dart';
import 'package:fashion_store/ui%20pages/drwaer%20pages/mans%20types/man%20types%20provider/manshoesprovider.dart';
import 'package:fashion_store/ui%20pages/drwaer%20pages/mans%20types/man%20types%20provider/manstrousersprovider.dart';
import 'package:fashion_store/ui%20pages/drwaer%20pages/mans%20types/man%20types%20provider/mansweatshirtsprovider.dart';
import 'package:fashion_store/ui%20pages/drwaer%20pages/mans%20types/man%20types%20provider/manwatcesprovider.dart';
// import 'package:fashion_store/ui%20pages/drwaer%20pages/mans%20types/mansjeans.dart';
import 'package:fashion_store/ui%20pages/drwaer%20pages/mensprovider.dart';
import 'package:fashion_store/ui%20pages/favouriteprovider.dart';
import 'package:fashion_store/ui%20pages/onboardingscreen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(MultiProvider(providers: [
     ChangeNotifierProvider(create: (_)=>Mensprovider()),
     ChangeNotifierProvider(create: (_)=>Favouriteprovider()),
     ChangeNotifierProvider(create: (_)=>Manshirtsprovider()),
     ChangeNotifierProvider(create: (_)=>Manshoesprovider()),
     ChangeNotifierProvider(create: (_)=>Manstrousersprovider()),
     ChangeNotifierProvider(create: (_)=>Mansweatshirtsprovider()),
     ChangeNotifierProvider(create: (_)=>Manwatcesprovider()),
  ],
   child: MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Splashscreen(),
    );
  }
}