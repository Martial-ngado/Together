import 'package:disparu/components/button.dart';
import 'package:disparu/components/my_textfield.dart';
import 'package:disparu/features/auth/presentation/cubits/auth_cubit.dart';
import 'package:disparu/features/auth/presentation/pages/Register_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class login extends StatefulWidget {   // <-- Nom de classe en majuscule
  const login({super.key});

  @override
  State<login> createState() => _loginState();
}

class _loginState extends State<login> {
  // Text controllers
  final emailController = TextEditingController();
  final pwController = TextEditingController();

  // Login method
  void login() {
    final String email = emailController.text;
    final String pw = pwController.text;

    final authCubit = context.read<AuthCubit>();

    // S'assurer que les champs email et mot de passe sont renseignés
    if (email.isNotEmpty && pw.isNotEmpty) {
      authCubit.login(email, pw);

    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Veuillez renseigner tous les champs'),
        ),
      );
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    pwController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
              
                  Image.asset('Assets/images/mainl.png'),   // <-- Assets en minuscules
              
                  const SizedBox(height: 20),
              
                  const Text(
                    'Bienvenue, heureux de vous revoir',
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
              
                  const SizedBox(height: 10),
              
                  // Email
                  mytextfield(

                    controller: emailController,
                    hintText: 'Email',
                    obscureText: false,
                  ),

                  const SizedBox(height: 25),
              
                  // Mot de passe
                  mytextfield(
                    controller: pwController,
                    hintText: 'Mot de passe',
                    obscureText: true,
                  ),
              
                  const SizedBox(height: 20),
              
                  // Mot de passe oublié
                  Row(
                    children:  [
                      Spacer(),
                      Text(
                        'Mot de passe oublié ?',
                        style: TextStyle(
                          color: Colors.blue.shade900,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,


                        ),
                      ),
              
                    ],
                  ),
              
              
                  const SizedBox(height: 25),
              
                  button(
                    onTap: () {
                      login();
                    },
                    text: 'Se connecter',
                  ),
              
                  const SizedBox(height: 30),
              
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Vous n'avez pas de compte ? "),
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => RegisterPage(),
                            ),
                          );
                        },
                        child: Text(
                          'Créer un compte',
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      )
                    ],
                  ),
                  SizedBox(height: 18,),
                  Row(
                    children: const [
                      Expanded(
                        child: Divider(
                          thickness: 2,
                          color: Colors.grey,
                        ),
                      ),
                      SizedBox(width: 10),
                      Text(
                        "Continuer Avec",
                        style: TextStyle(fontSize: 14, color: Colors.black),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Divider(
                          thickness: 2,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  )
              
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
