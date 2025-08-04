/*
 * @Author: wdz
 * @Date: 2025-06-16 16:24:41
 * @LastEditTime: 2025-06-18 19:03:21
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /soul_app/lib/components/back_to_top_button.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../utils/color.dart';

class BackToTopButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool show;

  const BackToTopButton({
    super.key,
    required this.onPressed,
    required this.show,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: show ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 200),
      child: show
          ? FloatingActionButton(
                  onPressed: onPressed,
                  backgroundColor: COLOR.playerThemColor,
                  heroTag: UniqueKey(),
                  child: const Icon(Icons.arrow_upward, color: Colors.white))
              .paddingOnly(bottom: 20.w)
          : const SizedBox.shrink(),
    );
  }
}
