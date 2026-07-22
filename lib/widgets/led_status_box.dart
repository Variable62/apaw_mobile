import 'package:flutter/material.dart';


class LedStatusBox extends StatelessWidget {

  final String state;


  const LedStatusBox({
    super.key,
    required this.state,
  });


  @override
  Widget build(BuildContext context){


    return Card(

      elevation:4,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),


      child: Padding(

        padding: const EdgeInsets.all(20),


        child: Column(

          crossAxisAlignment:
          CrossAxisAlignment.start,


          children:[


            const Center(
            child: Text(
                "LED State",
                style: TextStyle(
                fontSize:20,
                fontWeight:FontWeight.bold,
                ),
            ),
            ),


            const SizedBox(height:40),


            Row(

              mainAxisAlignment:
              MainAxisAlignment.spaceAround,


              children:[

                led(
                  "NORMAL",
                  Colors.green,
                  state=="NORMAL",
                ),


                led(
                  "WARNING",
                  Colors.orange,
                  state=="WARNING",
                ),


                led(
                  "DANGER",
                  Colors.red,
                  state=="DANGER",
                ),

              ],

            ),

          ],

        ),

      ),

    );

  }



  Widget led(
      String name,
      Color color,
      bool active,
  ){

    return Column(

      children:[

        Container(

          width:35,
          height:35,

          decoration:BoxDecoration(

            shape:BoxShape.circle,

            color:
            active
            ? color
            : Colors.grey.shade300,

          ),

        ),


        const SizedBox(height:8),


        Text(name),

      ],

    );

  }

}