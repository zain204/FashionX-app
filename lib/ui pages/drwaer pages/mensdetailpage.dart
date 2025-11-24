import 'package:fashion_store/ui%20pages/drwaer%20pages/mensprovider.dart';
import 'package:fashion_store/ui%20pages/favouriteprovider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Mensdetailpage extends StatelessWidget {
  final Map<String, dynamic> product;
  const Mensdetailpage({super.key,required this.product});

  @override
  Widget build(BuildContext context) {
    final mendetail = product;
    return Scaffold(
      appBar: AppBar(
        title: Text("mens detail page"),
        centerTitle: true,
      ),
      body: Column(

        children: [
          Image.asset(mendetail['image'],
          width: double.infinity,
          height: 400,),
          SizedBox(height: 20,),
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Text(mendetail['text'],style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),
              ),
              Spacer(),
              Padding(
                padding: const EdgeInsets.only(right: 20),
                child: IconButton(onPressed: (){
                Provider.of<Favouriteprovider>(context, listen: false).addToFavorites(mendetail);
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
      ) ,
    );
  }
}