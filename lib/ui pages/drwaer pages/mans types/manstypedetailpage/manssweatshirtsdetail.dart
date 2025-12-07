import 'package:fashion_store/ui%20pages/favouriteprovider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Manssweatshirtsdetail extends StatelessWidget {
  final Map<String, dynamic> product;
  const Manssweatshirtsdetail({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final menssweatdetail = product;
    return Scaffold(
      body: Column(

        children: [
          Image.asset(menssweatdetail['image'],
          width: double.infinity,
          height: 400,),
          SizedBox(height: 20,),
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Text(menssweatdetail['text'],style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),
              ),
              Spacer(),
              Padding(
                padding: const EdgeInsets.only(right: 20),
                child: IconButton(onPressed: (){
                Provider.of<Favouriteprovider>(context, listen: false).addToFavorites(menssweatdetail);
                }, icon: Icon(Icons.favorite_border)),
              )
            ],
          ),
          SizedBox(height: 40,),
          SizedBox(
            width: 320,
            height: 50,
            child: ElevatedButton(onPressed: (){}, child: Text("add to cart")))
        ],
      ),
    );
  }
}