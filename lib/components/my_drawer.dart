import 'package:disparu/components/drawer_tiles.dart';
import 'package:disparu/profile/presentation/profile_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../features/auth/presentation/cubits/auth_cubit.dart';

class My_drawer extends StatelessWidget {
  const My_drawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.grey.shade300,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            children: [
              const SizedBox(height: 50),

              Icon(Icons.person, size: 80, color: Colors.grey),
              Divider(
                color: Colors.grey,
              ),

              //home tile
              MydrawerTiles(
                  title: 'A C C E U I L',
                  icon: Icons.home,
                  onTap: () => Navigator.of(context).pop(),

              ),

              //profile tile
              MydrawerTiles(
                  title: 'P R O F I L E',
                  icon: Icons.person,
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>profile_page()));
                  }),

              MydrawerTiles(
                  title: 'S E A R C H',
                  icon: Icons.search,
                  onTap: () {}),

              MydrawerTiles(
                  title: 'P A R A M E T R E S',
                  icon: Icons.settings,
                  onTap: () {}),

              MydrawerTiles(
                  title: 'L O G O U T',
                  icon: Icons.logout,
                  onTap: () {
                    context.read<AuthCubit>().logout();
                  }),
            ],
          ),
        ),
      ),
    );
  }
}
