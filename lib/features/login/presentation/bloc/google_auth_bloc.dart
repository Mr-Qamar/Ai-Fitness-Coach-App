
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:final_year_project/features/login/domain/entities/users.dart';
import 'package:final_year_project/features/login/domain/repositories/auth_repository.dart';

abstract class AuthEvent extends Equatable {
  @override
  List<Object?> get props => [];
}
class AppStartedEvent extends AuthEvent{}
class SignInWithGoogleEvent extends AuthEvent{}
class SignOutWithGoogleEvent extends AuthEvent{}

abstract class AuthState extends Equatable {
  @override
  List<Object?> get props => [];
}
class AuthInitialState extends AuthState{}
class AuthLoadingState extends AuthState{}
class AuthSuccessState extends AuthState{
  final User user;
  AuthSuccessState({required this.user});
   @override
   List<Object?> get props => [user];
}
class AuthFailureState extends AuthState{
  final String errorMessage;
  AuthFailureState(this.errorMessage);
  @override
  List<Object?> get props => [errorMessage];
}
class AuthAuthticationState extends AuthState{
  final User user;
  AuthAuthticationState({required this.user});
   @override
   List<Object?> get props => [user];
  
}

class AuthUnAuthticationState extends AuthState{

}

class LogoutInitialState extends AuthState{}
class LogoutLoadingState extends AuthState{}
class LogoutSuccessState extends AuthState{}
class LogoutFailureState extends AuthState{
  final String errorMessage;
  LogoutFailureState(this.errorMessage);
  @override
  List<Object?> get props => [errorMessage];
}

class AuthBloc extends Bloc<AuthEvent,AuthState>{

  final AuthRepository authRepository;
  AuthBloc(this.authRepository):super(AuthInitialState())
  {

    on<AppStartedEvent>((event, emit) async{
        try{
      final user  =await authRepository.authticateUser();
        emit(AuthAuthticationState(user:  user));
      }catch(e){
        emit(AuthUnAuthticationState());
      }
      
    },);

    on<SignInWithGoogleEvent>((event, emit) async {
      
      emit(AuthLoadingState());
      try{
      final user  =await authRepository.signInWithGoogle();
        emit(AuthSuccessState(user:  user));
      }catch(e){
        emit(AuthFailureState(e.toString()));
      }
      
    },);
    on<SignOutWithGoogleEvent>((event, emit) async {
      
      emit(LogoutLoadingState());
      try{
        await authRepository.signOutWithGoogle();
        emit(LogoutSuccessState());
      }catch(e){
        emit(LogoutFailureState(e.toString()));
      }
      
    },);
  }

}


