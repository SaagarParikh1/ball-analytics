import 'package:flutter/material.dart';

class PlaybookPage extends StatelessWidget {
  const PlaybookPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Playbook'),
      ),
      body: const Center(
        child: Text('Playbook Manager Page'),
      ),
    );
  }
}
