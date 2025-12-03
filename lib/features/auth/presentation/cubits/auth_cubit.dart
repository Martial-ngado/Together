//Auth cubit state managment
 import 'package:disparu/features/auth/domain/entities/app_user.dart';
import 'package:disparu/features/auth/domain/repository/auth_repo.dart';
import 'package:disparu/features/auth/presentation/cubits/auth.states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit<AuthState>{
  final AuthRepo authRepo;
  AppUser? _currentUser;

  AuthCubit({required this.authRepo}) : super(AuthInitial());

  //check if user is already authenticated
  void checkAuth() async {
    final AppUser? user= await authRepo.getCurrentUser();

    if(user !=null){
      _currentUser = user;
      emit(Authenticated(user));
    } else {
      emit(Unauthenticated());
    }
    }

    //get current user

AppUser? get currentUser => _currentUser;

  //login with email and password

Future<void> login(String email, String pw) async {
  try {
    emit(AuthLoading());
    final user = await authRepo.LoginWithEmailPassword(email,pw);
    if (user!=null){
      _currentUser = user;
      emit(Authenticated(user));
    }
    else {
      emit(Unauthenticated());
    }

  } catch (e){
    emit(AuthError(e.toString()));
    emit(Unauthenticated());

  }

}
//register user
   Future<void> register(String name, String email, String pw) async{
     try {
       emit(AuthLoading());
       final user = await authRepo.registerWithEmailPassword(name,email,pw);
       if (user!=null){
         _currentUser = user;
         emit(Authenticated(user));
       }
       else {
         emit(Unauthenticated());
       }

     } catch (e){
       emit(AuthError(e.toString()));
       emit(Unauthenticated());

     }
   }
   //Loggout
   Future<void> logout() async{
  authRepo.logout();
  emit(Unauthenticated());
   }

  }


