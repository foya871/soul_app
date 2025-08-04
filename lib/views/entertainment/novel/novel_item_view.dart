/*
 * @Author: wangdazhuang
 * @Date: 2024-10-18 20:41:55
 * @LastEditTime: 2024-10-24 20:02:06
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /mitao_app/lib/src/views/novel/common/view/novel_item_view.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:soul_app/components/text_view.dart';
import 'package:soul_app/routes/routes.dart';
import 'package:soul_app/utils/extension.dart';

import '../../../../assets/styles.dart';
import '../../../components/image_view.dart';

class NovelItemView extends StatelessWidget {
  final int fictionId;
  final String novelName;
  final String coverImage;

  const NovelItemView({
    super.key,
    required this.fictionId,
    required this.novelName,
    required this.coverImage,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180.w,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            clipBehavior: Clip.hardEdge,
            decoration: BoxDecoration(borderRadius: Styles.borderRadius.m),
            child: ImageView(
              src: coverImage,
              height: 157.w,
              width: double.infinity,
              vertical: true,
              fit: BoxFit.cover,
            ),
          ),
          8.verticalSpace,
          TextView(
            text: novelName,
            fontSize: 12.w,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    ).onOpaqueTap(() {
      Get.toNovelRead(fictionId);
    });
  }
}
