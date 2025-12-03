import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../auth/presentation/cubits/auth_cubit.dart';

class home_page extends StatefulWidget {
  const home_page({super.key});

  @override
  State<home_page> createState() => _home_pageState();
}

class _home_pageState extends State<home_page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
appBar: AppBar(
  title: Text('Home'),
  centerTitle: true,
  actions: [
    IconButton(onPressed: (){
      context.read<AuthCubit>().logout();
    }, icon: const Icon(Icons.logout))
  ],
),

    );
  }
}
