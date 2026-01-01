import 'package:final_year_project/features/login/data/data_sources/firebase_dataSource.dart';
import 'package:final_year_project/features/login/domain/entities/users.dart';
import 'package:final_year_project/features/login/domain/repositories/auth_repository.dart';

   

class FirebaseAuthRepository implements AuthRepository {
  
  final FirebaseAuthDataSource dataSource;

  FirebaseAuthRepository(this.dataSource);

 
  
  
  @override
  Future<void> signOutWithGoogle() async{
   await dataSource.signOutWithGoogle();
  }

  @override
  Future<User> signInWithGoogle() async {
    final user= await
      dataSource.signInWithGoogle();
      return User(name: user.name, profileImageUrl: user.profileImageUrl);
  }
  
  @override
  Future<User> authticateUser() async {
     final user= await
      dataSource.authenticateUser();
      return User(name: user.name, profileImageUrl: user.profileImageUrl);

  }
}

