import 'package:flutter/material.dart';


class FsrGauge extends StatelessWidget {

  final String name;
  final double value;


  const FsrGauge({
    super.key,
    required this.name,
    required this.value,
  });


  Color getColor(){

    if(value < 80){
      return Colors.green;
    }
    else if(value < 150){
      return Colors.orange;
    }
    else{
      return Colors.red;
    }

  }


  @override
  Widget build(BuildContext context){

    return Column(

      children: [

        Text(
          name,
          style: const TextStyle(
            fontSize:15,
            fontWeight: FontWeight.w600,
          ),
        ),


        const SizedBox(height:8),


        Stack(

          alignment: Alignment.center,

          children: [

            SizedBox(

              width:72,
              height:72,

              child: CircularProgressIndicator(

                value: value / 200,

                strokeWidth:10,

                backgroundColor:
                Colors.grey.shade300,

                color:getColor(),

              ),

            ),


            Text(
              value.toInt().toString(),

              style: const TextStyle(
                fontSize:22,
                fontWeight:FontWeight.bold,
              ),

            ),

          ],

        ),


        const SizedBox(height:5),


        const Text(
          "mmHg",
          style: TextStyle(
            fontSize:13,
            color: Colors.grey,
          ),
        ),

      ],

    );

  }

}