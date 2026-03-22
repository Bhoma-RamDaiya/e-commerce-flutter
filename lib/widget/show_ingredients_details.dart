import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ShowIngredientsWidget extends StatelessWidget {
  const ShowIngredientsWidget({super.key, required this.itemQuantity, required this.itemName});
  final String itemQuantity;
 final String itemName;


  @override
  Widget build(BuildContext context) {
   return Column(
     children: [
       Text(itemQuantity , style: const TextStyle(
         fontSize: 15,
         fontWeight: FontWeight.bold,
         color: Colors.black,
       ),),
       const SizedBox(height: 7),
        Text(itemName, style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: Color(0xffc8c8c8)
        ),
        ),
     ],
   );
  }
}



