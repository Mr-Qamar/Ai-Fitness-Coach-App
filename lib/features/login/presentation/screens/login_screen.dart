
import 'package:final_year_project/features/login/presentation/bloc/google_auth_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;

    return BlocListener<AuthBloc,AuthState>(
      listener: (BuildContext context, AuthState state) { 
        if(state is AuthLoadingState){
          // Show loading indicator or similar
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (context) => const Center(child: CircularProgressIndicator()),
          );
        } else {
          // Hide loading indicator
          Navigator.of(context, rootNavigator: true).pop(); // Close the dialog
        }

        if(state is AuthSuccessState){
          
      Navigator.pushReplacementNamed(context, '/home',arguments:  state.user);
    
          
           
        } else if(state is AuthFailureState){
          // Show error message
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Login Failed lol: ${state.errorMessage}')),
          );
        }
      },
      child: Scaffold(
        body: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                'assets/login_bc.jpg',
                fit: BoxFit.cover,
              ),
            ),
            Positioned(
              left: 24,
              right: 24,
              top: screenHeight * 0.70,
              child: SizedBox(
                width: screenWidth - 48,
                height: 50,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 4,
                  ),
                  icon: Image.asset(
                    'assets/google_icon.png',
                    height: 24,
                    width: 24,
                  ),
                  label: const Text(
                    'Sign up with Google',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  onPressed: () async {
                    BlocProvider.of<AuthBloc>(context).add(SignInWithGoogleEvent());
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


