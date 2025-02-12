import 'package:flutter/material.dart';

class GameplanPage extends StatelessWidget {
  const GameplanPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gameplan'),
      ),
      body: const Center(
        child: Text('Create a Practice Script pdf or Create a Game Callsheet pdf Page'),
      ),
    );
  }
}
