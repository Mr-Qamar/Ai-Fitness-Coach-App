
import 'package:final_year_project/features/workout/presentation/screens/workout_card.dart';
import 'package:final_year_project/features/workout/presentation/screens/workout_list.dart';
import 'package:final_year_project/features/workout/presentation/screens/workout_all_screen.dart';
import 'package:final_year_project/cores/theme.dart';
import 'package:flutter/material.dart';


class WorkoutMain extends StatelessWidget{
  const WorkoutMain({super.key});

  @override
  Widget build(BuildContext context) {
    
     return Scaffold(
      appBar: AppBar(
         centerTitle: true,title: Text("Workout",
        style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25),),),
     body: Column(mainAxisAlignment: MainAxisAlignment.center,
     crossAxisAlignment: CrossAxisAlignment.start,

      children: [
      Expanded(flex:50,  child: Padding(
        padding: const EdgeInsets.only(left:  24.0),
        child: Text("Get In Shape",
        style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25),),
      ))
      ,Expanded(flex:400, child: WorkoutCard()),
      Spacer(flex: 25,),
      Expanded(flex:50,  child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Padding(
        padding: const EdgeInsets.only(left:  24.0),
        child: Text("Popular Exercises",
        style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25),),
      ),
      Padding(
        padding: const EdgeInsets.only(right:  24.0),
        child: GestureDetector(
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => WorkoutAllScreen())),
          child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.accent.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'View All',
                    style: TextStyle(
                      color: AppColors.accent,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
        ),
      ),
      ],)),
      Spacer(flex: 25,),
      Expanded(flex:230,  child: WorkoutList()),
      Spacer(flex: 220,),
     ],),
     );
  }
  
}

