import 'package:fashion_store/ui%20pages/drwaer%20pages/mensdetailpage.dart';
import 'package:fashion_store/ui%20pages/drwaer%20pages/mensprovider.dart';
import 'package:fashion_store/ui%20pages/favouriteprovider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Favouritescreen extends StatelessWidget {
  const Favouritescreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favdata = Provider.of<Favouriteprovider>(context).favouritess;
    return Scaffold(
      appBar: AppBar(
        title: Text('favourite'),
      ),
       body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10), 
        itemCount: favdata.length,
        itemBuilder: (context,index)
        
        {
             return GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Mensdetailpage(product: favdata[index],)));
              },
               child: Container(
                width: 125,
                decoration: BoxDecoration(
                  
                  borderRadius: BorderRadius.circular(12)
                ),
                 child: Padding(
                   padding: const EdgeInsets.only(left: 20),
                   child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                             children: [
                               ClipRRect(
                                borderRadius: BorderRadius.circular(18),
                                child: Image.asset(favdata[index]['image'],height: 110,width: 150,fit: BoxFit.cover,)),
                               Text(favdata[index]['text'],style: TextStyle(fontSize: 20,fontWeight:FontWeight.bold ),),
                               Text("price ${favdata[index]['price']}",style: TextStyle(fontSize: 20,fontWeight:FontWeight.w500 ),),
                               
                             ],
                           ),
                 ),
               ),
             );
        }),
    );
  }
}