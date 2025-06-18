import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';

class MyTheme {
  static ThemeData LightTheme(BuildContext context) => ThemeData(
    //accent color
   colorScheme: ColorScheme.light(
    primary: darkBluishColor,
    secondary: darkBluishColor, // ← Tumhara accent color
  ),
      primarySwatch: Colors.deepPurple,
      cardColor: Colors.white,
      canvasColor: creamColor,
      // cart button color
      floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: darkBluishColor
),


    // app bar
    appBarTheme: AppBarTheme(
       elevation: 0.0,
        iconTheme: IconThemeData(color: Colors.black),
        centerTitle: true,
        toolbarTextStyle: TextStyle(color: Colors.black, fontSize: 18),
    titleTextStyle: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
      ));

  static ThemeData DarkTheme(BuildContext context) => ThemeData(
    //accent color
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
    // app bar
    appBarTheme: AppBarTheme(
        color: Colors.black,
        elevation: 0.0,
        iconTheme: IconThemeData(color: Colors.white),
        centerTitle: true,
       toolbarTextStyle: TextStyle(color: Colors.white, fontSize: 18),
    titleTextStyle: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
         )
      );

  //colors
  static Color creamColor = Color(0xfff5f5f5);
  static Color darkcreamColor = Vx.gray900;
  static Color darkBluishColor = Color(0xff403b58);
  static Color lightBluishColor = Vx.indigo500;
}
