import 'dart:async';
import 'package:flutter/material.dart';
import 'package:untitled/Box.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<String> boardValues = ["", "", "", "", "", "", "", "", ""];
  int counter = 0;
  int scorePlayer1 = 0;
  int scorePlayer2 = 0;
  int _seconds = 0;
  Timer? _timer;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF00D2FF), Color(0xFF3A7BD5)],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      SizedBox(height: 20),
                      Container(
                        padding: EdgeInsets.symmetric(vertical: 19),
                        margin: EdgeInsets.only(
                          top: 25,
                          right: 16,
                          left: 16,
                          bottom: 32,
                        ),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(44),
                        ),
                        child: Text(
                          timerText,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 32,
                          ),
                        ),
                      ),
                      Text(
                        currentPlayer(),
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 36,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                    margin: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(44),
                    ),

                    child: Column(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Box(
                                index: 0,
                                value: boardValues[0],
                                onTap: onTap,
                              ),
                              Box(
                                index: 1,
                                value: boardValues[1],
                                onTap: onTap,
                              ),
                              Box(
                                index: 2,
                                value: boardValues[2],
                                onTap: onTap,
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Row(
                            children: [
                              Box(
                                index: 3,
                                value: boardValues[3],
                                onTap: onTap,
                              ),
                              Box(
                                index: 4,
                                value: boardValues[4],
                                onTap: onTap,
                              ),
                              Box(
                                index: 5,
                                value: boardValues[5],
                                onTap: onTap,
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Row(
                            children: [
                              Box(
                                index: 6,
                                value: boardValues[6],
                                onTap: onTap,
                              ),
                              Box(
                                index: 7,
                                value: boardValues[7],
                                onTap: onTap,
                              ),
                              Box(
                                index: 8,
                                value: boardValues[8],
                                onTap: onTap,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void onTap(int index) {
    if (boardValues[index].isNotEmpty) return;
    setState(() {
      boardValues[index] = counter.isEven ? "x" : "o";
      counter++;
    });
  }

  void clare({bool nextPlayer2 = false}) {
    boardValues = ["", "", "", "", "", "", "", "", ""];
    counter = nextPlayer2 ? 1 : 0;
  }

  bool theWiner(String symbol) {
    for (int i = 0; i < 9; i += 3) {
      if (boardValues[i] == symbol &&
          boardValues[i + 1] == symbol &&
          boardValues[i + 2] == symbol) {
        return true;
      }
    }

    for (int i = 0; i < 3; i++) {
      if (boardValues[i] == symbol &&
          boardValues[i + 3] == symbol &&
          boardValues[i + 6] == symbol) {
        return true;
      }
    }

    if (boardValues[0] == symbol &&
        boardValues[4] == symbol &&
        boardValues[8] == symbol) {
      return true;
    }

    if (boardValues[2] == symbol &&
        boardValues[4] == symbol &&
        boardValues[6] == symbol) {
      return true;
    }

    return false;
  }

  String currentPlayer() {
    if (_seconds >= 120) {
      resetTimer();
      clare();
      return "It’s a Draw!";
    } else if (counter >= 9) {
      clare();
      return "It’s a Draw!";
    }
    if (theWiner("x")) {
      clare();
      return "Player 1 Wins!";
    } else if (theWiner("o")) {
      clare();
      return "Player 2 Wins!";
    } else {
      return counter.isEven ? "Player 1’s Turn" : "Player 2’s Turn";
    }
  }

  void startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_seconds < 120) {
        setState(() {
          _seconds++;
        });
      }
    });
  }

  void resetTimer() {
    setState(() {
      _seconds = 0;
    });
    startTimer();
  }

  String get timerText {
    final minutes = (_seconds ~/ 60).toString().padLeft(2, '0');
    final secs = (_seconds % 60).toString().padLeft(2, '0');
    return "$minutes:$secs";
  }

  @override
  void initState() {
    super.initState();
    startTimer();
  }
}
