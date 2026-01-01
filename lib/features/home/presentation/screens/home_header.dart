
import 'package:final_year_project/features/login/domain/entities/users.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:final_year_project/features/home/presentation/bloc/home_bloc.dart';
import 'package:final_year_project/features/home/presentation/bloc/home_events.dart';


class FitnessHeader extends StatefulWidget {
   const FitnessHeader({super.key, required this.user});
  final User user;



  

  @override
  State<FitnessHeader> createState() => _FitnessHeaderState();
}




class _FitnessHeaderState extends State<FitnessHeader> {

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 70),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Row: Greeting (left) + Avatar (right)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Greeting text
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                      Text(
                        "Hello, ${widget.user.name}",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                  SizedBox(height: 4),
                  Text(
                    "Welcome to Fitness Coach",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),                 
                GestureDetector(
                  onTap: () {
                    // Navigate to Profile tab by updating NavigationBloc
                    context.read<NavigationBloc>().add(NavigationItemSelectedEvent(4));
                  },
                  child: CircleAvatar(
                    backgroundColor: Colors.black,
                    radius: 20,
                    backgroundImage: NetworkImage(widget.user.profileImageUrl),
                  ),
                )
                  
               
            ],
          ),

        ],
      ),
    );
  }
}
