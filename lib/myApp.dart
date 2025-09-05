import 'package:flutter/material.dart';
import 'package:tic_tac_toe_game/logic_build.dart';

class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Tic Tac Toe Game",
      home: LogicBuild(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.purple
      ),
    );
  }
}
