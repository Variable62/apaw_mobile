import 'package:flutter/material.dart';


class GyroBox extends StatelessWidget {

  final int gyX;
  final int gyY;


  const GyroBox({

    super.key,

    required this.gyX,
    required this.gyY,

  });



  @override
  Widget build(BuildContext context){

    return Row(

      children:[


        Expanded(

          child: gyroCard(

            "Gyro X",

            "$gyX°",

          ),

        ),


        const SizedBox(width:8),



        Expanded(

          child: gyroCard(

            "Gyro Y",

            "$gyY°",

          ),

        ),


      ],

    );

  }



  Widget gyroCard(
      String title,
      String value,
  ){

    return Card(

      elevation:4,

      shape:RoundedRectangleBorder(

        borderRadius:
        BorderRadius.circular(20),

      ),



      child:Padding(

        padding:
        const EdgeInsets.all(16),


        child:Column(

          mainAxisAlignment:
          MainAxisAlignment.center,


          children:[


            Text(

              title,

              style:
              const TextStyle(

                fontSize:16,

                fontWeight:
                FontWeight.bold,

              ),

            ),



            const SizedBox(height:8),



            Text(

              value,

              style:
              const TextStyle(

                fontSize:26,

                fontWeight:
                FontWeight.bold,

              ),

            ),


          ],

        ),

      ),

    );

  }

}