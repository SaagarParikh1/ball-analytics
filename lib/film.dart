import 'package:flutter/material.dart';

class FilmPage extends StatelessWidget {
  const FilmPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Film'),
      ),
      body: const Center(
        child: Text('Film Analyzer Page'),
      ),
    );
  }
}
