import 'package:fashion_store/ui%20pages/drwaer%20pages/mensdetailpage.dart';
import 'package:fashion_store/ui%20pages/drwaer%20pages/mensprovider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Manstrousers extends StatelessWidget {
  const Manstrousers({super.key});

  @override
  Widget build(BuildContext context) {
    final mendata = Provider.of<Mensprovider>(context).mdata;
    return Scaffold(
      appBar: AppBar(
        title: Text('Mens collection'),
      ),
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10), 
        itemCount: mendata.length,
        itemBuilder: (context,index)
        
        {
             return GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Mensdetailpage(product: mendata[index],)));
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
                                child: Image.asset(mendata[index]['image'],height: 110,width: 150,fit: BoxFit.cover,)),
                               Text(mendata[index]['text'],style: TextStyle(fontSize: 20,fontWeight:FontWeight.bold ),),
                               Text("price ${mendata[index]['price']}",style: TextStyle(fontSize: 20,fontWeight:FontWeight.w500 ),),
                               
                             ],
                           ),
                 ),
               ),
             );
        }),
    );
  }
}