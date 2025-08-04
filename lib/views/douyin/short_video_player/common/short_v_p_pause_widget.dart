import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../generate/app_image_path.dart';

class ShortVPPauseWidget extends StatelessWidget {
  const ShortVPPauseWidget({super.key});

  @override
  Widget build(BuildContext context) => Center(
        child: Image.asset(
          AppImagePath.short_short_play_btn,
          width: 78.w,
          height: 62.w,
        ),
      );
}
