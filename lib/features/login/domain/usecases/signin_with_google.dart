import 'package:final_year_project/features/login/domain/entities/users.dart';
import 'package:final_year_project/features/login/domain/repositories/auth_repository.dart';

class SignInWithGoogle {

  final AuthRepository repository;

  SignInWithGoogle(this.repository);

  Future<User> call() async {
    final user =await repository.signInWithGoogle();
    return User(name: user.name, profileImageUrl: user.profileImageUrl);
  }
}



class SignOutGoogle {

  final AuthRepository repository;

  SignOutGoogle(this.repository);

  Future<void> call() async {
    return await repository.signOutWithGoogle();
  }
}
