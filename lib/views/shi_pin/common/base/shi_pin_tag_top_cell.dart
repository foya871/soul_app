/*
 * @Author: wangdazhuang
 * @Date: 2025-02-22 13:30:34
 * @LastEditTime: 2025-02-24 14:45:51
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /pornhub_app/lib/views/shi_pin/common/base/shi_pin_tag_cell.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../assets/styles.dart';
import '../../../../model/tag/tags_model.dart';
import '../../../../model/tag/tags_top_model.dart';
import '../../../../utils/color.dart';
import '../../../../utils/extension.dart';

class ShiPinTagTopCell extends StatelessWidget {
  final TagsBase model;
  final int? selectedId;
  final VoidCallback? onTap;

  const ShiPinTagTopCell(this.model,
      {super.key, required this.selectedId, this.onTap});

  @override
  Widget build(BuildContext context) => Container(
        width: 76.w,
        height: 30.w,
        margin: EdgeInsets.only(top: 10.w),
        alignment: Alignment.center,
        decoration: selectedId == model.classifyId
            ? BoxDecoration(
                borderRadius: Styles.borderRadius.all(16.w),
                color: COLOR.white.withOpacity(0.2),
              )
            : BoxDecoration(
                borderRadius: Styles.borderRadius.all(16.w),
                color: COLOR.color_161616,
              ),
        child: Text(
          model.tagsTitle ?? "",
          style: TextStyle(
            color: selectedId == model.classifyId
                ? COLOR.color_FF9000
                : COLOR.white,
            fontSize: 13.w,
          ),
        ),
      ).onTap(onTap);
}
