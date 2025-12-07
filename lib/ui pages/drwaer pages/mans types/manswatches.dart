import 'package:fashion_store/ui%20pages/drwaer%20pages/mans%20types/man%20types%20provider/manwatcesprovider.dart';
import 'package:fashion_store/ui%20pages/drwaer%20pages/mans%20types/manstypedetailpage/manswatchesdetail.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Manswatches extends StatelessWidget {
  const Manswatches({super.key});

  @override
  Widget build(BuildContext context) {
    final manswatches = Provider.of<Manwatcesprovider>(context).mwatches;
    return Scaffold(
      appBar: AppBar(
        title: Text("mans watches"),
      ),
      body:  GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10), 
        itemCount: manswatches.length,
        itemBuilder: (context,index)
        
        {
             return GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Manswatchesdetail(product: manswatches[index],)));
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
                                child: Image.asset(manswatches[index]['image'],height: 110,width: 150,fit: BoxFit.cover,)),
                               Text(manswatches[index]['text'],style: TextStyle(fontSize: 20,fontWeight:FontWeight.bold ),),
                               Text("price ${manswatches[index]['price']}",style: TextStyle(fontSize: 20,fontWeight:FontWeight.w500 ),),
                               
                             ],
                           ),
                 ),
               ),
             );
        }),
    );
  }
}