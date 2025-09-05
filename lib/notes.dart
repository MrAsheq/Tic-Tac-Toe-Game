/// Features:
/// AI opponent
/// 3x3 tap detection
/// animated 'x' and 'o' - placed
/// winner detection- rows, columns
/// highlight winning or draw or lose
/// reset button

import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const TicTacToeApp());
}

class TicTacToeApp extends StatelessWidget {
  const TicTacToeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Tic Tac Toe",
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const TicTacToeGame(),
    );
  }
}

class TicTacToeGame extends StatefulWidget {
  const TicTacToeGame({super.key});

  @override
  State<TicTacToeGame> createState() => _TicTacToeGameState();
}

class _TicTacToeGameState extends State<TicTacToeGame> {
  List<String> board = List.filled(9, ""); // Game board
  String currentPlayer = "X"; // Player always "X"
  String winner = "";

  final List<List<int>> winPatterns = [
    [0, 1, 2],
    [3, 4, 5],
    [6, 7, 8],
    [0, 3, 6],
    [1, 4, 7],
    [2, 5, 8],
    [0, 4, 8],
    [2, 4, 6],
  ];

  final Random _random = Random();

  // Handle player tap
  void _handleTap(int index) {
    if (board[index] == "" && winner == "" && currentPlayer == "X") {
      setState(() {
        board[index] = "X";
        _checkWinner();
        if (winner == "") {
          currentPlayer = "O";
          _computerMove(); // AI plays
        }
      });
    }
  }

  // Simple AI move (random empty cell)
  void _computerMove() async {
    await Future.delayed(const Duration(milliseconds: 500)); // delay for realism
    List<int> emptyCells = [];
    for (int i = 0; i < board.length; i++) {
      if (board[i] == "") emptyCells.add(i);
    }
    if (emptyCells.isNotEmpty && winner == "") {
      int move = emptyCells[_random.nextInt(emptyCells.length)];
      setState(() {
        board[move] = "O";
        _checkWinner();
        if (winner == "") {
          currentPlayer = "X";
        }
      });
    }
  }

  // Check winner or draw
  void _checkWinner() {
    for (var pattern in winPatterns) {
      String a = board[pattern[0]];
      String b = board[pattern[1]];
      String c = board[pattern[2]];
      if (a != "" && a == b && b == c) {
        winner = a;
        return;
      }
    }
    if (!board.contains("") && winner == "") {
      winner = "Draw";
    }
  }

  // Reset game
  void _resetGame() {
    setState(() {
      board = List.filled(9, "");
      currentPlayer = "X";
      winner = "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo.shade50,
      appBar: AppBar(
        title: const Text("Tic Tac Toe (vs Computer)"),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Game status
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              winner == ""
                  ? "Turn: $currentPlayer"
                  : (winner == "Draw" ? "It’s a Draw!" : "Winner: $winner 🎉"),
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),

          // Game board
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: 9,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () => _handleTap(index),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 6,
                          offset: const Offset(2, 2),
                        ),
                      ],
                    ),
                    child: Center(
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 400),
                        transitionBuilder: (child, animation) =>
                            ScaleTransition(scale: animation, child: child),
                        child: Text(
                          board[index],
                          key: ValueKey(board[index]),
                          style: TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            color: board[index] == "X"
                                ? Colors.blue
                                : Colors.red,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // Reset button
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: ElevatedButton(
              onPressed: _resetGame,
              style: ElevatedButton.styleFrom(
                padding:
                const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text(
                "Reset Game",
                style: TextStyle(fontSize: 20),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
