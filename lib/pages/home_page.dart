import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final days = 30;
    final name = "Tanu";
    var version = 1.0;
    return Scaffold(
     drawer: Drawer(),
      appBar: AppBar(title: Text("catalog app"),),
       body: Center(
        child: Container(
          child: Text(" welcome to my $days of flutter challenge by $name ")),
           )
    );
  }
}
