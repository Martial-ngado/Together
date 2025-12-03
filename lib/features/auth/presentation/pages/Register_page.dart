import 'package:disparu/components/button.dart';
import 'package:disparu/components/my_textfield.dart';
import 'package:disparu/features/auth/presentation/cubits/auth_cubit.dart';
import 'package:disparu/features/auth/presentation/pages/login_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  // text controllers
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final pwController = TextEditingController();
  final confirmPwController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    pwController.dispose();
    confirmPwController.dispose();
    super.dispose();
  }

  void register() {
    final String name = nameController.text;
    final String email = emailController.text;
    final String pw = pwController.text;
    final String confirmPw = confirmPwController.text;

    // 1️⃣ Vérifier que tous les champs sont remplis
    if (name.isEmpty || email.isEmpty || pw.isEmpty || confirmPw.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Veuillez renseigner tous les champs')),
      );
      return;
    }

    // 2️⃣ Vérifier le format de l’email
    final emailRegex = RegExp(r"^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$");
    if (!emailRegex.hasMatch(email)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Email invalide')),
      );
      return;
    }

    // 3️⃣ Vérifier correspondance des mots de passe
    if (pw != confirmPw) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Les mots de passe ne sont pas identiques')),
      );
      return;
    }

    // 4️⃣ Tout est bon → Appel à l’AuthCubit
    final authCubit = context.read<AuthCubit>();
    authCubit.register(name, email, pw);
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
                  Image.asset('Assets/images/mainl.png'),
                  const SizedBox(height: 15),

                  const Text(
                    'Crée ton compte vite fait',
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),
                  const SizedBox(height: 10),

                  // Name
                  mytextfield(
                    controller: nameController,
                    hintText: 'Nom',
                    obscureText: false,
                  ),
                  const SizedBox(height: 10),

                  // Email
                  mytextfield(
                    controller: emailController,
                    hintText: 'Email...',
                    obscureText: false,
                  ),
                  const SizedBox(height: 10),

                  // Password
                  mytextfield(
                    controller: pwController,
                    hintText: 'Mot de passe',
                    obscureText: true,
                  ),
                  const SizedBox(height: 10),

                  // Confirm password
                  mytextfield(
                    controller: confirmPwController,
                    hintText: 'Confirmer mot de passe',
                    obscureText: true,
                  ),
                  const SizedBox(height: 18),

                  button(
                    onTap: register,
                    text: 'Créer mon compte',
                  ),

                  const SizedBox(height: 30),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("J'ai déjà un compte !  "),
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const login()),
                          );
                        },
                        child: Text(
                          'Me connecter',
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),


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
                        "Creer un compte avec",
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
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
