import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';

class Start extends StatefulWidget {
  const Start({super.key});

  @override
  State<Start> createState() => _StartState();
}

class _StartState extends State<Start> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF00D2FF), Color(0xFF3A7BD5)],
          ),
        ),
        child: Column(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: double.infinity,
                  height: MediaQuery.of(context).size.height * 0.60,
                  child: Image.asset(
                    "assets/image/Frame 1.png",
                    fit: BoxFit.cover,
                  ),
                ),
                Text(
                  "Tic Tac Toe",
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 45,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            Spacer(),
            Text(
              "Tap to Start",
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 24,
                color: Colors.white,
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Expanded(
                child: Bounceable(
                  onTap: () {
                    Navigator.pushReplacementNamed(context, '/home');
                  },
                  child: Container(
                    height: 150,
                    padding: EdgeInsets.symmetric(vertical: 19),
                    margin: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(32),
                    ),
                    child: Row(
                      spacing: 80,
                      children: [
                        SizedBox(width: 10),
                        Image.asset(
                          "assets/image/x.png",
                          width: 80,
                          height: 80,
                        ),
                        Image.asset(
                          "assets/image/o.png",
                          width: 80,
                          height: 80,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}
