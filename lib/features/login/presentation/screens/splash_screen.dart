import 'package:final_year_project/features/login/presentation/bloc/google_auth_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>  with SingleTickerProviderStateMixin {
   late AnimationController _controller;
  double progress = 0.0;

  @override
  void initState() {
    super.initState();
 _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..addListener(() {
          if(_controller.isCompleted){
      final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      context.read<AuthBloc>().add(AppStartedEvent());
    } else {
      Navigator.pushReplacementNamed(context,'/login');
    }
    } 
        setState(() {});
      })..forward()
       
      
      ;


  }
    @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final height=MediaQuery.of(context).size.height;
    final width=MediaQuery.of(context).size.width;  
    return 
     BlocListener<AuthBloc,AuthState>(
       listener: (BuildContext context, state) { 
        if(state is AuthAuthticationState){
          Navigator.pushReplacementNamed(context,'/home',arguments: state.user);
        }else if (state is AuthUnAuthticationState){
          Navigator.pushReplacementNamed(context,'/login');
        }
        },
       child: Scaffold(
          body: Stack(
          fit: StackFit.expand,
          children: [
        Image.asset(
          'assets/splash.jpg',
          fit: BoxFit.cover,
        ),
        Container(
          color: Colors.black.withValues(alpha: 0.3),
        ),
        
        // Text at 80% height
        Positioned(
          top: height * 0.80,
          left: width * 0.25, 
          child: Text(
            'AI Fitness Coach',
            style: GoogleFonts.lobster(
              fontSize: 32,
              color: Colors.white,
            ),
          ),
        ),
        
        Positioned(
          bottom: height * 0.05,
          left: width * 0.1,
          right: width * 0.1,
          child: LinearProgressIndicator(
            borderRadius: BorderRadius.circular(20),
            value: _controller.value,
            backgroundColor: Colors.white,
            valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
            minHeight: 8,
          ),
        ),
          ],
        ),
        
           ),
     );
  }
}