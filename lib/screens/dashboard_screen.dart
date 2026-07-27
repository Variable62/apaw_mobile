import 'package:flutter/material.dart';
import '../widgets/gyro_box.dart';
import '../widgets/state_box.dart';
import '../widgets/led_status_box.dart';
import '../widgets/fsr_grid_box.dart';
import '../widgets/compact_status_box.dart';

class DashboardScreen extends StatelessWidget {

  const DashboardScreen({super.key});
  @override
  Widget build(BuildContext context){

    return Scaffold(

appBar: AppBar(
  backgroundColor: Colors.blue.shade700,
  foregroundColor: Colors.white,
  elevation: 3,
  centerTitle: true,

  title: const Row(
    mainAxisSize: MainAxisSize.min,
    children: [

      Icon(Icons.monitor_heart),

      SizedBox(width: 8),

      Text(
        "APAW Dashboard",
        style: TextStyle(
          fontWeight: FontWeight.bold,
          letterSpacing: 0.8,
        ),
      ),

    ],
  ),
),


      body: SingleChildScrollView(

        padding: const EdgeInsets.all(12),

        child: Column(

          crossAxisAlignment:
          CrossAxisAlignment.stretch,
          children:[
            StateBox(
              state:"NORMAL",
            ),

            const SizedBox(height:6),

            GyroBox(
              gyX:2,
              gyY:-1,
            ),

            const SizedBox(height:6),

            LedStatusBox(
              state:"NORMAL",
            ),

            const SizedBox(height:6),

            Row(
            children:[
                Expanded(
                child:CompactStatusBox(
                    title:"Pressure",
                    value:"3.21 PSI",
                    color:Colors.blue,
                ),
                ),
                Expanded(
                child:CompactStatusBox(
                    title:"Pump",
                    value:"ON",
                    color:Colors.green,
                ),
                ),
                Expanded(
                child:CompactStatusBox(
                    title:"Valve",
                    value:"OFF",
                    color:Colors.grey,
                ),
                ),
            ],
            ),
            const SizedBox(height:6),
            FsrGridBox(
              fsr1:120,
              fsr2:98,
              fsr3:150,
              fsr4:110,
              fsr5:130,
              fsr6:90,
            ),
          ],
        ),
      ),
    );
  }
}