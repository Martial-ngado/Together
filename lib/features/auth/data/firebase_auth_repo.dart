import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:disparu/features/auth/domain/entities/app_user.dart';
import 'package:disparu/features/auth/domain/repository/auth_repo.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAuthRepo implements AuthRepo{
  final FirebaseAuth firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;
  @override
  Future<AppUser?> LoginWithEmailPassword(String email, String password) async {
    //attemps to sign
    try{
      UserCredential userCredential = await firebaseAuth.signInWithEmailAndPassword(email: email, password: password);

      //create User

      AppUser user = AppUser(
          uid: userCredential.user!.uid,
          email: email,
          name: 'name');

      //return the AppUser
      return user;

    }
    catch (e){
      throw Exception('Connexion echoue : $e');

    }

  }

  @override
  Future<AppUser?> registerWithEmailPassword(
      String name, String email, String password) async {
    //attemps to sign up
    try{
      UserCredential userCredential = await firebaseAuth.createUserWithEmailAndPassword(email: email, password: password);

      //create User

      AppUser user = AppUser(
          uid: userCredential.user!.uid,
          email: email,
          name: name,
      );

      //return the AppUser
        //  save user to firestore
      await firebaseFirestore.collection("users").doc(user.uid).set(user.toJson());
      return user;

    }
    catch (e){
      throw Exception('Connexion echoue : $e');

    }
  }


  @override
  Future<AppUser?> getCurrentUser() async{
   //get the user that is actually logged in from firebase
    final firebaseUser = firebaseAuth.currentUser;

    //no user logged in

    if (firebaseUser==null){
      return null;
    }

    //user is logged in
    return AppUser(
        uid: firebaseUser.uid,
        email: firebaseUser.email!,
        name: '');
  }

  @override
  Future<void> logout() async {
    await firebaseAuth.signOut();

  }
  
  
  
}