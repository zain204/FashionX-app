import 'package:fashion_store/ui%20pages/drwaer%20pages/mans%20types/man%20types%20provider/manshirtsprovider.dart';
import 'package:fashion_store/ui%20pages/drwaer%20pages/mans%20types/manstypedetailpage/mshirtsdetail.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Mansshirts extends StatelessWidget {
  const Mansshirts({super.key});

  @override
  Widget build(BuildContext context) {
    final shirtsdata = Provider.of<Manshirtsprovider>(context).mshirtsdata;
    return Scaffold(
      appBar: AppBar(
        title: Text("mans shirts"),
      ),
      body:  GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10), 
        itemCount:shirtsdata.length,
        itemBuilder: (context,index)
        
        {
             return GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Mshirtsdetail(product: shirtsdata[index],)));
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
                                child: Image.asset(shirtsdata[index]['image'],height: 110,width: 150,fit: BoxFit.cover,)),
                               Text(shirtsdata[index]['text'],style: TextStyle(fontSize: 20,fontWeight:FontWeight.bold ),),
                               Text("price ${shirtsdata[index]['price']}",style: TextStyle(fontSize: 20,fontWeight:FontWeight.w500 ),),
                               
                             ],
                           ),
                 ),
               ),
             );
        }),
    );
  }
}