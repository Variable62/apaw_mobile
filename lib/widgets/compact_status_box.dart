import 'package:flutter/material.dart';


class CompactStatusBox extends StatelessWidget {

  final String title;
  final String value;
  final Color color;


  const CompactStatusBox({

    super.key,

    required this.title,
    required this.value,
    required this.color,

  });


  @override
  Widget build(BuildContext context){

    return Card(

      elevation:3,

      shape: RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(15),
      ),


      child: Padding(

        padding:
        const EdgeInsets.all(10),


        child: Column(

          children:[


            Text(

              title,

              style:
              const TextStyle(

                fontSize:14,

                fontWeight:
                FontWeight.bold,

              ),

            ),


            const SizedBox(height:8),


            Text(

              value,

              style:TextStyle(

                fontSize:18,

                fontWeight:
                FontWeight.bold,

                color:color,

              ),

            ),


          ],

        ),

      ),

    );

  }

}