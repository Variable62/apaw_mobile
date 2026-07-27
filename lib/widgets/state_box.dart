import 'package:flutter/material.dart';


class StateBox extends StatelessWidget {

  final String state;


  const StateBox({
    super.key,
    required this.state,
  });


  Color getColor(){

    switch(state){

      case "NORMAL":
        return Colors.green;

      case "WARNING":
        return Colors.orange;

      case "DANGER":
        return Colors.red;

      default:
        return Colors.grey;

    }

  }



  @override
  Widget build(BuildContext context){

    return Card(

      elevation:4,

      shape: RoundedRectangleBorder(

        borderRadius:
        BorderRadius.circular(20),

      ),


      child: Padding(

        padding:
        const EdgeInsets.all(12),


        child: Column(

          mainAxisAlignment:
          MainAxisAlignment.center,


          crossAxisAlignment:
          CrossAxisAlignment.center,


          children:[


            Icon(

              Icons.monitor_heart,

              size:38,

              color:getColor(),

            ),



            const SizedBox(height:8),



            const Text(

              "STATE",

              textAlign:
              TextAlign.center,


              style:TextStyle(

                fontSize:16,

                fontWeight:
                FontWeight.bold,

              ),

            ),



            const SizedBox(height:4),



            Text(

              state,


              textAlign:
              TextAlign.center,


              style:TextStyle(

                fontSize:28,

                fontWeight:
                FontWeight.bold,

                color:getColor(),

              ),

            ),


          ],

        ),

      ),

    );

  }

}