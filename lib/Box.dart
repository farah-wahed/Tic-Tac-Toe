import 'package:flutter/material.dart';

class Box extends StatelessWidget {
  const Box({
    super.key,
    required this.index,
     required this.onTap,
    this.value,
  });

  final int index;
  final void Function(int) onTap;
  final String? value;

  @override
  Widget build(BuildContext context) {
    int row = index ~/ 3;
    int col = index % 3;
    Widget? content;
    if (value == "x") {
      content = Image.asset("assets/image/x.png", width: 80, height: 80);
    } else if (value == "o") {
      content = Image.asset("assets/image/o.png", width: 80, height: 80);
    }

    return Expanded(
      child: GestureDetector(
        onTap: () => onTap(index),
        child: Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            border: Border(
              top: row == 0 ? BorderSide.none :  BorderSide(width: 1),
              left: col == 0 ? BorderSide.none :  BorderSide(width: 1),
              right: col == 2 ? BorderSide.none :  BorderSide(width: 1),
              bottom: row == 2 ? BorderSide.none :  BorderSide(width: 1),
            ),
          ),
          child: content,
        ),
      ),
    );
  }
}
