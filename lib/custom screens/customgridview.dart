import 'package:flutter/material.dart';

class Customgridview extends StatelessWidget {
  final String url;
  final String text;
  final double fontsize;
  final FontWeight fontweight;
  final int itemCount;
  const Customgridview({super.key, required this.url, required this.text, required this.fontsize, required this.fontweight,  required this.itemCount, });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10
      ),
      itemCount: itemCount ,
       itemBuilder: (context,index){
        return Column(
          children: [
            Container(
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage(url))
              ),
            ),
            Text(text,style: TextStyle(fontSize: fontsize,fontWeight:fontweight ),)
          ],
        );
       });
  }
}