import 'package:final_year_project/cores/theme.dart';
import 'package:flutter/material.dart';
import 'package:final_year_project/features/workout/presentation/screens/workout_detail_screen.dart';

class WorkoutListCard extends StatelessWidget{
  final String icon;
  final String workoutName;
  final String availableWorkouts;
  final String time;

  const WorkoutListCard({super.key, required this.icon,required this.workoutName,required this.availableWorkouts,required this.time}
  );
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => WorkoutDetailScreen(
              workoutName: workoutName,
              icon: icon,
              availableWorkouts: int.parse(availableWorkouts),
              time: time,
            ),
          ),
        );
      },
      child: Container(
         margin: EdgeInsets.only(left: 16),
         padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: AppGradients.orange, begin: Alignment.topLeft, end: Alignment.bottomRight),
              borderRadius: BorderRadius.circular(20),
            ),
      width: 150,
      child: Column(
    
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Entry Level Tag
          Image.asset(icon ,width: 40,height: 40,color:Colors.black54),
          SizedBox(height: 12),
      
          // Title
          Text(
            workoutName,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 8),
      
          // Subtitle
          Text(
            '$availableWorkouts Workouts ',
            style: TextStyle(
              
              color: Colors.white38,
            ),
          ),
          SizedBox(height: 16),
      
          // Duration Row
          Row(
            children: [
              Icon(Icons.av_timer, color: Colors.white,size: 20,),
              SizedBox(width: 8),
              Text(
                time,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.white54,
                ),
              ),
            ],
          ),
        ],
      ),
    ),
    );
  }
}

class WorkoutList extends StatelessWidget {

  final List workoutList=[
    {
    'icon':"assets/workout_icon.png",
    'workoutName':"Belly Fit",
    'availableWorkouts':"4",
    'time':"45min",
    },
    {
    'icon':"assets/workout_icon.png",
    'workoutName':"leg & lower body",
    'availableWorkouts':"4",
    'time':"45min",
    },
    {
    'icon':"assets/workout_icon.png",
    'workoutName':"Arms & Upper body",
    'availableWorkouts':"4",
    'time':"45min",
    },
    {
    'icon':"assets/workout_icon.png",
    'workoutName':"Chest & Back",
    'availableWorkouts':"4",
    'time':"45min",
    },
    {
    'icon':"assets/workout_icon.png",
    'workoutName':"Neck & Chin",
    'availableWorkouts':"4",
    'time':"30min",
    },
    {
    'icon':"assets/workout_icon.png",
    'workoutName':"cardio/Full body",
    'availableWorkouts':"4",
    'time':"45min",
    },
  ];

   WorkoutList({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(scrollDirection:Axis.horizontal,
    children: List.generate(workoutList.length, (index) {
      final item=workoutList[index];
      return WorkoutListCard(
        icon: item['icon'],
         workoutName:item ['workoutName'],
          availableWorkouts: item['availableWorkouts'],
           time: item['time']);
    },),);
  }
}