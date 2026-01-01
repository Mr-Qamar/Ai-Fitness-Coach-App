import 'dart:async';
import 'package:final_year_project/features/login/data/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:cloud_firestore/cloud_firestore.dart';


class FirebaseAuthDataSource {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  
  GoogleSignInAccount? currentUser;


  Future<UserModel> signInWithGoogle() async {
    GoogleSignIn currentUser = GoogleSignIn.instance;
    final GoogleSignInAccount user=await  currentUser.authenticate();
    final googleAuth = user.authentication;
    final credential = GoogleAuthProvider.credential(
      accessToken: null,
      idToken: googleAuth.idToken,
    );
    
    UserCredential userCredential= await _auth.signInWithCredential(credential);
      User? firebaseUser = userCredential.user;

  // Store user data in Firestore
  await FirebaseFirestore.instance.collection('users').doc(firebaseUser?.uid).set({
    'uid': firebaseUser?.uid,
    'email': user.email,
    'name': user.displayName,
    'profileUrl': user.photoUrl,
    'lastLogin': FieldValue.serverTimestamp(),
  }, SetOptions(merge: true)); // merge to avoid overwriting existing data
    
     return authenticateUser();
     
  }

  Future<void> signOutWithGoogle() async {
    await GoogleSignIn.instance.signOut();
    await _auth.signOut();
 
  }

  Future<UserModel> authenticateUser()async{
    final user=_auth.currentUser?.uid;
     if (user == null) throw Exception("No user logged in");
    final data=await FirebaseFirestore.instance.collection('users').doc(user).get();
    final passer=UserModel(name: data['name'], profileImageUrl:data['profileUrl']);
    return passer ;

  }
  
}



