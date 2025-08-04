/*
 * @Author: wdz
 * @Date: 2025-02-19 14:41:24
 * @LastEditTime: 2025-06-18 09:10:21
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /soul_app/lib/views/player/views/av_player_loading.dart
 */
import 'package:flutter/material.dart';
import '../../../generate/app_image_path.dart';

class AvPlayerLoading extends StatelessWidget {
  const AvPlayerLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Image.asset(AppImagePath.player_loading, width: 90, height: 90),
    );
  }
}
