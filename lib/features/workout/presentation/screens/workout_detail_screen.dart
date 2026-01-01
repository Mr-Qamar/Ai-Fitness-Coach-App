import 'package:flutter/material.dart';
import 'package:final_year_project/features/workout/data/workout_exercises_data.dart';
import 'package:final_year_project/features/workout/presentation/screens/youtube_video_screen.dart';

class WorkoutDetailScreen extends StatelessWidget {
  final String workoutName;
  final String icon;
  final int availableWorkouts;
  final String time;

  const WorkoutDetailScreen({
    super.key,
    required this.workoutName,
    required this.icon,
    required this.availableWorkouts,
    required this.time,
  });

  // Get actual workout exercises based on workout name
  List<Map<String, dynamic>> _getWorkoutExercises() {
    return WorkoutExercisesData.getExercisesForWorkout(workoutName);
  }

  @override
  Widget build(BuildContext context) {
    final exercises = _getWorkoutExercises();

    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        backgroundColor: Colors.grey.shade200,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          workoutName,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 25,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Section with Icon and Info
          Container(
            margin: EdgeInsets.all(16),
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Image.asset(
                  icon,
                  width: 60,
                  height: 60,
                  color: Colors.black54,
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        workoutName,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(Icons.av_timer, color: Colors.black87, size: 20),
                          SizedBox(width: 8),
                          Text(
                            time,
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.black87,
                            ),
                          ),
                          SizedBox(width: 16),
                          Icon(Icons.fitness_center, color: Colors.black87, size: 20),
                          SizedBox(width: 8),
                          Text(
                            '$availableWorkouts Workouts',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          // Available Workouts List Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
            child: Text(
              'Available Workouts',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 22,
                color: Colors.black,
              ),
            ),
          ),
          
          // Workouts List
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 16),
              itemCount: exercises.length,
              itemBuilder: (context, index) {
                final exercise = exercises[index];
                return Container(
                  margin: EdgeInsets.only(bottom: 12),
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          // Navigate to YouTube video screen
                          final videoUrl = WorkoutExercisesData.getVideoUrl(exercise['videoId']);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => YouTubeVideoScreen(
                                videoUrl: videoUrl,
                              ),
                            ),
                          );
                        },
                        child: Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: Colors.blue.shade100,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.play_circle_fill,
                            color: Colors.blue,
                            size: 30,
                          ),
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              exercise['name'],
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              exercise['description'],
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.black54,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 8),
                      Row(
                        children: [
                          Icon(Icons.av_timer, color: Colors.black54, size: 18),
                          SizedBox(width: 4),
                          Text(
                            exercise['duration'],
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

