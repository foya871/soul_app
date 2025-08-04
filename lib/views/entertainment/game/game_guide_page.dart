import 'package:flutter/material.dart';
import 'package:soul_app/generate/app_image_path.dart';

class GameGuidePage extends StatelessWidget {
  const GameGuidePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("新手攻略")),
      body: SingleChildScrollView(
        child: Image.asset(AppImagePath.guide),
      ),
    );
  }
}
