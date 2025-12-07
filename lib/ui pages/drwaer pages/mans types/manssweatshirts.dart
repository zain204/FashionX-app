import 'package:fashion_store/ui%20pages/drwaer%20pages/mans%20types/man%20types%20provider/mansweatshirtsprovider.dart';
import 'package:fashion_store/ui%20pages/drwaer%20pages/mans%20types/manstypedetailpage/manssweatshirtsdetail.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Manssweatshirts extends StatelessWidget {
  const Manssweatshirts({super.key});

  @override
  Widget build(BuildContext context) {
    final menssweat = Provider.of<Mansweatshirtsprovider>(context).msweatshirts;
    return Scaffold(
      appBar: AppBar(
        title: Text("mans sweat shirts"),
      ),
      body:  GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10), 
        itemCount: menssweat.length,
        itemBuilder: (context,index)
        
        {
             return GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Manssweatshirtsdetail(product: menssweat[index],)));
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
                                child: Image.asset(menssweat[index]['image'],height: 110,width: 150,fit: BoxFit.cover,)),
                               Text(menssweat[index]['text'],style: TextStyle(fontSize: 20,fontWeight:FontWeight.bold ),),
                               Text("price ${menssweat[index]['price']}",style: TextStyle(fontSize: 20,fontWeight:FontWeight.w500 ),),
                               
                             ],
                           ),
                 ),
               ),
             );
        }),
    );
  }
}