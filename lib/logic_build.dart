import 'package:flutter/material.dart';

class LogicBuild extends StatefulWidget {
  const LogicBuild({super.key});

  @override
  State<LogicBuild> createState() => _LogicBuildState();
}

class _LogicBuildState extends State<LogicBuild> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Tic Tac Toe",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 30,
          ),
        ),
        backgroundColor: Colors.purple,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text("Winner is: LOGIC"),
          ),
          // gridview.builder
          GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8
            ),
            itemBuilder: (context, index){
              return GestureDetector();
            },
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              onPressed: () {},
              child: Text(
                "Reset Game",
                style: TextStyle(fontSize: 20, color: Colors.purple),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
