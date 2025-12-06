import 'package:flutter/material.dart';

class MydrawerTiles extends StatelessWidget {
  final String title;
  final IconData icon;
  final void Function()? onTap;

  const MydrawerTiles({
    super.key,
    required this.title,
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title),
      leading: Icon(icon),
      onTap: (){},
    );
  }
}
