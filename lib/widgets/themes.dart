import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';

class MyTheme {
  static ThemeData LightTheme(BuildContext context) => ThemeData(
   colorScheme: ColorScheme.light(
    secondary: darkBluishColor, // ← Tumhara accent color
  ),
      primarySwatch: Colors.deepPurple,
      cardColor: Colors.white,
      canvasColor: creamColor,
      // cart button color
      floatingActionButtonTheme: FloatingActionButtonThemeData(
  backgroundColor: darkBluishColor
),
    
    appBarTheme: AppBarTheme(
       elevation: 0.0,
        iconTheme: IconThemeData(color: Colors.black),
        centerTitle: true,
        toolbarTextStyle: Theme.of(context).textTheme.bodyMedium,
        titleTextStyle: Theme.of(context).textTheme.titleLarge,
      ));

  static ThemeData DarkTheme(BuildContext context) => ThemeData(
       colorScheme: ColorScheme.dark(
    secondary: Colors.white, // ← Same accent for dark mode
  ),
      primarySwatch: Colors.deepPurple,
      cardColor: Colors.black,
      canvasColor: darkcreamColor,
      // cart button color
    floatingActionButtonTheme: FloatingActionButtonThemeData(
  backgroundColor: lightBluishColor
),
    
    appBarTheme: AppBarTheme(
        color: Colors.black,
        elevation: 0.0,
        iconTheme: IconThemeData(color: Colors.white),
        centerTitle: true,
        toolbarTextStyle: Theme.of(context).textTheme.bodyMedium,
        titleTextStyle: Theme.of(context).textTheme.titleLarge,
       
      )
      );

  //colors
  static Color creamColor = Color(0xfff5f5f5);
  static Color darkcreamColor = Vx.gray900;
  static Color darkBluishColor = Color(0xff403b58);
  static Color lightBluishColor = Vx.indigo500;
}
