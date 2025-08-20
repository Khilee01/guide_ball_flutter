import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(MaterialApp(home: BallPage()));
}

class BallPage extends StatelessWidget {
  const BallPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      appBar: AppBar(
        title: Text(
          "Ask Me Anything",
          style: TextStyle(
            color: Colors.white,
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.blue.shade900,
      ),
      body: GuideBall(),
    );
  }
}

class GuideBall extends StatefulWidget {
  const GuideBall({super.key});

  @override
  State<GuideBall> createState() => _GuideBallState();
}

class _GuideBallState extends State<GuideBall> {
  int ballNo = 1;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        child: TextButton(
          onPressed: () {
            setState(() {
              ballNo = Random().nextInt(5) + 1;
            });
          },
          child: Image.asset("images/ball$ballNo.png"),
        ),
      ),
    );
  }
}
