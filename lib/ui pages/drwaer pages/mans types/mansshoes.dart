import 'package:fashion_store/ui%20pages/drwaer%20pages/mans%20types/man%20types%20provider/manshoesprovider.dart';
import 'package:fashion_store/ui%20pages/drwaer%20pages/mans%20types/manstypedetailpage/mansshoesdetail.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Mansshoes extends StatelessWidget {
  const Mansshoes({super.key});

  @override
  Widget build(BuildContext context) {
    final shoesdata = Provider.of<Manshoesprovider>(context).mshoesdata;
    return Scaffold(
      appBar: AppBar(
        title: Text("mans shoes"),
      ),
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10), 
        itemCount:shoesdata.length,
        itemBuilder: (context,index)
        
        {
             return GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Mansshoesdetail(product: shoesdata[index],)));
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
                                child: Image.asset(shoesdata[index]['image'],height: 110,width: 150,fit: BoxFit.cover,)),
                               Text(shoesdata[index]['text'],style: TextStyle(fontSize: 20,fontWeight:FontWeight.bold ),),
                               Text("price ${shoesdata[index]['price']}",style: TextStyle(fontSize: 20,fontWeight:FontWeight.w500 ),),
                               
                             ],
                           ),
                 ),
               ),
             );
        }),
    );
  }
}