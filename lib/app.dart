import 'package:disparu/features/auth/data/firebase_auth_repo.dart';
import 'package:disparu/features/auth/presentation/cubits/auth.states.dart';
import 'package:disparu/features/auth/presentation/cubits/auth_cubit.dart';
import 'package:disparu/features/auth/presentation/pages/login_page.dart';
import 'package:disparu/features/post/presentation/pages/home_page.dart';
import 'package:disparu/features/post/presentation/pages/splash.dart';
import 'package:disparu/profile/presentation/profile_page.dart';
import 'package:disparu/themes/light_mode.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'features/auth/presentation/pages/auth_page.dart';

class MyApp extends StatelessWidget {
  final authRepo = FirebaseAuthRepo();


  MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    //provide cubit to the app

    return BlocProvider(
        create: (context)=> AuthCubit(authRepo: authRepo)..checkAuth(),
            child: MaterialApp(
              debugShowCheckedModeBanner: false,
              theme: lightMode,
              home: BlocConsumer<AuthCubit, AuthState>(
                  builder: (context, AuthState) {
                    print(AuthState);
                    //unauthenticated
                    if (AuthState is Unauthenticated){
                      return const login();
                    }
                    if (AuthState is Authenticated){
                      return const home_page();
                    }
                    //loading...
                    else {
                      return const Scaffold(
                        body: Center(child: CircularProgressIndicator(),),
                      );
                    }
                  },
                  listener: (context, state){
                    if (AuthState is AuthError){
                      ScaffoldMessenger.of(context).showSnackBar((SnackBar(content: Text('Details incorrect'))));
                    }

                  }
              ),
        
    ),
    );
    
  }
}