import 'package:final_year_project/features/home/presentation/bloc/home_bloc.dart';
import 'package:final_year_project/features/home/presentation/screens/home_screen.dart';
import 'package:final_year_project/features/login/data/data_sources/firebase_dataSource.dart';
import 'package:final_year_project/features/login/data/repositories/firebase_auth_repo.dart';
import 'package:final_year_project/features/login/presentation/bloc/google_auth_bloc.dart';
import 'package:final_year_project/features/login/presentation/screens/login_screen.dart';
import 'package:final_year_project/features/login/presentation/screens/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:final_year_project/cores/theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  GoogleSignIn.instance.initialize();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: [SystemUiOverlay.bottom]); // Hides status bar only 
  runApp(const MyApp()
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<HomeToggleBloc>(create: (context) => HomeToggleBloc()),
        BlocProvider<NavigationBloc>(create: (context) => NavigationBloc()),
        BlocProvider<AuthBloc>(
          create: (context) => AuthBloc(FirebaseAuthRepository(FirebaseAuthDataSource())),
        ),
      ],
      child: MaterialApp(
        initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/home':(context)=> HomeScreen(),
      },
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: AppTheme.lightTheme,
        ),
    );
  }
}




