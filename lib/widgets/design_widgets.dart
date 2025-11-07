import 'package:flutter/material.dart';

class MyAppBar extends StatelessWidget implements PreferredSizeWidget {
  bool centerTitle;
  Color backgroundColor;
  Color foregroundColor;
  String title;
  double elevation;

  MyAppBar({
    this.centerTitle = true,
    required this.title,
    this.foregroundColor = Colors.white,
    this.backgroundColor = Colors.green,
    this.elevation = 0
  });


  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor:backgroundColor,
      foregroundColor: foregroundColor,
      title: Text(title),
      centerTitle: centerTitle,
      elevation: elevation,
      iconTheme: IconThemeData(color: foregroundColor),

    );
  }
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}


