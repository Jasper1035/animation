import 'package:flutter/material.dart';

class Alignanimation extends StatefulWidget {
  const Alignanimation({super.key});

  @override
  State<Alignanimation> createState() => _AlignanimationState();
}

class _AlignanimationState extends State<Alignanimation> {
  final position = [
    Alignment.bottomLeft,
    Alignment.topRight,
    Alignment.bottomRight,
    Alignment.topLeft,
    Alignment.bottomCenter,
  ];

  int index = 0;
  // bool selected = false;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          // selected = !selected;
          index = (index + 1) % position.length;
        });
      },
      child: Center(
        child: Container(
          width: double.infinity,
          height: 250,
          color: Colors.blueGrey,
          child: AnimatedAlign(
            // alignment: selected ? Alignment.topRight : Alignment.bottomLeft,
            alignment: position[index],
            duration: Duration(seconds: 1),
            curve: Curves.slowMiddle,
            child: Container(
              margin: EdgeInsets.all(10),
              // padding: EdgeInsets.all(10),
              height: 50,
              width: 50,
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
