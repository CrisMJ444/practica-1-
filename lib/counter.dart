import 'package:flutter/material.dart ';
import 'package:proyecto1/Widgets/myclicks.dart';
import 'package:proyecto1/Widgets/appbar.dart';
import 'package:proyecto1/Widgets/button.dart';


class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key}); 
    @override
    State<CounterScreen> createState() => _CounterScreenState();

}

 class _CounterScreenState extends State<CounterScreen>{
    MyClicks myClicks = MyClicks();

  @override
  Widget build(BuildContext context) {
  return Scaffold(

   appBar: WidgetAppbar(title: "Counter App",
    onPress: ()=> setState(myClicks.resetState),
    ), 
   body: Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "${myClicks.count}",
         style: TextStyle(
          fontSize: 160,
          fontWeight: FontWeight.w100)
        ),
        Text("Clicks", style: TextStyle(fontSize: 25),),
      ],
    ),
  ),
  floatingActionButton: Column(
    mainAxisAlignment: MainAxisAlignment.end,
    children: [
    
       MyButton(

          icon: Icons.refresh_outlined, 
          onPress: ()=> setState(myClicks.resetState),
        
    ),

          SizedBox(height: 10,),
          MyButton(icon:Icons.exposure_minus_1_outlined, onPress:()=>setState(myClicks.minusState)),
          SizedBox(height: 10,),
          MyButton(icon:Icons.plus_one, onPress: ()=>setState(myClicks.plusSate)),

        ],
      ),
    );
  }

}