import 'package:final_year_project/features/home/presentation/bloc/home_bloc.dart';
import 'package:final_year_project/features/home/presentation/bloc/home_state.dart';
import 'package:final_year_project/features/home/presentation/screens/custom_floating_action_button.dart';
import 'package:final_year_project/features/home/presentation/screens/custom_navigation_bar.dart';
import 'package:final_year_project/features/home/presentation/screens/home_card.dart';
import 'package:final_year_project/features/home/presentation/screens/home_header.dart';
import 'package:final_year_project/features/login/domain/entities/users.dart';
import 'package:final_year_project/features/meal/presentation/screens/meal_main.dart';
import 'package:final_year_project/features/profile/presentation/screens/profile_main.dart';
import 'package:final_year_project/features/workout/presentation/screens/workout_main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  

  @override
  Widget build(BuildContext context) {
    final user = ModalRoute.of(context)?.settings.arguments as User ;
 
    return  Builder(
      builder: (context) {
        return Scaffold(
          
            bottomNavigationBar:Stack(
              children:[
                FitnessHeader(user: user),
                BlocBuilder<NavigationBloc,NavigationState>(builder: (context, state) {
                          if(state.selectedIndex == 0) { return HomeHealthActivity();}
                   else if(state.selectedIndex == 1) {return WorkoutMain();}
                   else if(state.selectedIndex == 2) {return HomeHealthActivity();}
                   else if(state.selectedIndex == 3) {return const MealMain();}
                   else if(state.selectedIndex == 4) {return const ProfileMain();}
                      else{  return Container();}
                },),
                 CustomNavigationBar(),
                CustomFloatingActionButton(),
              ]
            ),
        
          );
      }
    );
    
  }
}
