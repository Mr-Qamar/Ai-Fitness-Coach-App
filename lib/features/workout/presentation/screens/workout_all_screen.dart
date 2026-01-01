import 'package:flutter/material.dart';
import 'package:final_year_project/cores/theme.dart';
import 'package:final_year_project/features/workout/presentation/screens/workout_detail_screen.dart';

class WorkoutAllScreen extends StatelessWidget {
  final List workoutList = [
    {
      'icon': "assets/workout_icon.png",
      'workoutName': "Belly Fit",
      'availableWorkouts': "4",
      'time': "45min",
    },
    {
      'icon': "assets/workout_icon.png",
      'workoutName': "leg & lower body",
      'availableWorkouts': "4",
      'time': "45min",
    },
    {
      'icon': "assets/workout_icon.png",
      'workoutName': "Arms & Upper body",
      'availableWorkouts': "4",
      'time': "45min",
    },
    {
      'icon': "assets/workout_icon.png",
      'workoutName': "Chest & Back",
      'availableWorkouts': "4",
      'time': "45min",
    },
    {
      'icon': "assets/workout_icon.png",
      'workoutName': "Neck & Chin",
      'availableWorkouts': "4",
      'time': "30min",
    },
    {
      'icon': "assets/workout_icon.png",
      'workoutName': "cardio/Full body",
      'availableWorkouts': "4",
      'time': "45min",
    },
  ];

  WorkoutAllScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('All Workouts')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.9,
          ),
          itemCount: workoutList.length,
          itemBuilder: (context, index) {
            final item = workoutList[index];
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => WorkoutDetailScreen(
                      workoutName: item['workoutName'],
                      icon: item['icon'],
                      availableWorkouts: int.parse(item['availableWorkouts']),
                      time: item['time'],
                    ),
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                   gradient: LinearGradient(
                colors: AppGradients.purple,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.white.withOpacity(0.05),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(item['icon'], width: 40, height: 40, color: Colors.white54),
                    const SizedBox(height: 12),
                    Text(
                      item['workoutName'],
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white),
                    ),
                    const Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('${item['availableWorkouts']} Workouts', style: TextStyle(color: Colors.white54)),
                        Text(item['time'], style: TextStyle(color: Theme.of(context).colorScheme.primary)),
                      ],
                    )
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
