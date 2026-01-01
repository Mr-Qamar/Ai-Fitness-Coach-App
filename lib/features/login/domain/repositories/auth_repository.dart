
import 'package:final_year_project/features/login/domain/entities/users.dart';


abstract class AuthRepository {
  Future<User> signInWithGoogle();
  Future<void> signOutWithGoogle();
  Future<User> authticateUser();
}