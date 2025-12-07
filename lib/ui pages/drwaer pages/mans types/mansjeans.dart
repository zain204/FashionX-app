import 'package:fashion_store/ui%20pages/drwaer%20pages/mans%20types/man%20types%20provider/manstrousersprovider.dart';
import 'package:fashion_store/ui%20pages/drwaer%20pages/mans%20types/manstypedetailpage/manstrousersdetail.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Mansjeans extends StatelessWidget {
  const Mansjeans({super.key});

  @override
  Widget build(BuildContext context) {
    final mantrousers = Provider.of<Manstrousersprovider>(context).mtrousers;
    return Scaffold(
      appBar: AppBar(
        title: Text("mans jeans"),
      ),
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10), 
        itemCount: mantrousers.length,
        itemBuilder: (context,index)
        
        {
             return GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Manstrousersdetail(product: mantrousers[index],)));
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
                                child: Image.asset(mantrousers[index]['image'],height: 110,width: 150,fit: BoxFit.cover,)),
                               Text(mantrousers[index]['text'],style: TextStyle(fontSize: 20,fontWeight:FontWeight.bold ),),
                               Text("price ${mantrousers[index]['price']}",style: TextStyle(fontSize: 20,fontWeight:FontWeight.w500 ),),
                               
                             ],
                           ),
                 ),
               ),
             );
        }),
    );
  }
}