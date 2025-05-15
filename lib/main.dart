import 'package:flutter/material.dart';
import 'package:flutter_application_1/pages/home_page.dart';
import 'package:flutter_application_1/pages/login_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
   
    return MaterialApp(
    themeMode: ThemeMode.light,
      darkTheme: ThemeData(brightness: Brightness.dark),
      theme: ThemeData(
        
          primarySwatch: Colors.purple,
          appBarTheme: AppBarTheme(
              backgroundColor: Color.fromARGB(255, 104, 90, 108),
              foregroundColor: Colors.white
        
              )
              ),
              //  initialRoute: "/home",
      
                   routes: {
                    "/":(context) => LoginPage(),
                    "/home":(context) => HomePage(),
                    "/login":(context) => LoginPage()
                    },
    );

  }

}

