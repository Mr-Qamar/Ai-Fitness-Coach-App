import 'package:final_year_project/features/home/presentation/bloc/home_bloc.dart';
import 'package:final_year_project/features/home/presentation/bloc/home_events.dart';
import 'package:final_year_project/features/home/presentation/bloc/home_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// ignore: must_be_immutable
class CustomNavigationBar  extends StatefulWidget{

   CustomNavigationBar({super.key});


  final List<Map<String, dynamic>> _navItems = [
    {'icon': "assets/home_icon.png", 'label': 'Home'},
    {'icon': "assets/workout_icon.png", 'label': 'Workout'},
    {'icon': "assets/meal_icon.png", 'label': 'Workout'},
    {'icon': "assets/meal_icon.png", 'label': 'Meal'},
    {'icon': "assets/profile_icon.png", 'label': 'Profile'},
  ];

  @override
  State<CustomNavigationBar> createState() => _CustomNavigationBarState();
}

class _CustomNavigationBarState extends State<CustomNavigationBar> {
  
  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    return Positioned(
              left: 24,
              right: 24,
              top: screenHeight * 0.88,
              child: SizedBox(
                width: screenWidth - 48,
                height: 75,
                child :
            Container(
              width: screenWidth - 48,
                height: 75,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                ),
            child:CustomPaint(
            size: Size(MediaQuery.of(context).size.width-48, 75),
            painter: BottomBarPainter(),
          child:
             BlocBuilder<NavigationBloc,NavigationState>(
               builder: (context,state) {
                 return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(widget._navItems.length, (index) {
                    final item =widget._navItems[index];
                    final isSelected = state.selectedIndex == index;
                     if(index==2){
                      return SizedBox(width: 48); // Space for FAB
                     }
                    return GestureDetector(
                      onTap: () {
                        context.read<NavigationBloc>().add(NavigationItemSelectedEvent(index));
                        },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                        decoration: BoxDecoration(
                          color: isSelected ? Colors.blue : Colors.transparent,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Image.asset(item["icon"], width: 24, height: 24, color: Colors.white),
                            Text(
                              item['label'],
                              style: const TextStyle(color: Colors.white, fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                             );
               }
             ),
          ),
              ),
            ),);
  }
}


class BottomBarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color =   Colors.black // black with transparency
      ..style = PaintingStyle.fill;

    Path path = Path();
    path.moveTo(0, 20);

    // Top left curve
    path.quadraticBezierTo(0, 0, 20, 0);

    path.lineTo(size.width * 0.35, 0);

    // Curve dip in center
    path.quadraticBezierTo(
      size.width * 0.40, 0,
      size.width * 0.40, 7,
    );
    path.arcToPoint(
      Offset(size.width * 0.60, 7),
      radius: const Radius.circular(12),
      clockwise: false,
    );
    path.quadraticBezierTo(
      size.width * 0.60, 0,
      size.width * 0.65, 0,
    );

    path.lineTo(size.width - 20, 0);

    // Top right curve
    path.quadraticBezierTo(size.width, 0, size.width, 20);

    path.lineTo(size.width, size.height - 20);

    // Bottom right curve
    path.quadraticBezierTo(
        size.width, size.height, size.width - 20, size.height);

    path.lineTo(20, size.height);

    // Bottom left curve
    path.quadraticBezierTo(0, size.height, 0, size.height - 20);

    path.close();

    canvas.drawShadow(path, Colors.black.withValues(alpha: 0.4), 6, true);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}