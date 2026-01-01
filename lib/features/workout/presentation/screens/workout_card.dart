import 'package:flutter/material.dart';
import 'package:final_year_project/cores/theme.dart';
import 'package:final_year_project/features/workout/presentation/screens/youtube_video_screen.dart';

class WorkoutCard extends StatelessWidget{
  const WorkoutCard({super.key});

  
  @override
  Widget build(BuildContext context) {

      final width=MediaQuery.of(context).size.width;
    final height=MediaQuery.of(context).size.height;
    return Stack(children: [
      Positioned(
      left: 24,right: 24,top: height*0.04,
      height:height*0.3 ,
       child: Container(
       decoration: BoxDecoration(
         gradient: LinearGradient(
           colors: AppGradients.purple,
           begin: Alignment.topLeft,
           end: Alignment.bottomRight,
         ),
        borderRadius: BorderRadius.all(Radius.circular(25)) ),
        child: Row(
          children: [
          Expanded(flex: 1,
      child: Padding(
        padding: const EdgeInsets.only(left: 16.0,top: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Entry Level Tag
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: const Color.fromARGB(82, 255, 255, 255),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'Entry Level',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 12),
        
            // Title
            Text(
              'Warm Up',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 8),
        
            // Subtitle
            Text(
              'Each Workout has video for you',
              style: TextStyle(
                fontSize: 16,
                color: Colors.white70,
              ),
            ),
            SizedBox(height: 16),
        
            // Duration Row
            Row(
              children: [
                // Icon(Icons.play_circle_fill, color: Colors.white,size: 40,),
                 GestureDetector(
                        onTap: () {
                          // Navigate to YouTube video screen
                          final videoUrl = "_6-k5-w1bZw";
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
                            color: const Color.fromARGB(82, 255, 255, 255),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.play_circle_fill,
                            color: AppGradients.blue[1],
                            size: 30,
                          ),
                        ),
                      ),
                SizedBox(width: 8),
                Text(
                  '5 Minutes',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
          Spacer(flex: 1,)
        ],),
        )
        ),
        Positioned(left: width/2, bottom: height*0.005, width: width/2, height: height*0.4, 
        child: Image.asset('assets/shoulder_press.png'))
    ],);
  
  }
}