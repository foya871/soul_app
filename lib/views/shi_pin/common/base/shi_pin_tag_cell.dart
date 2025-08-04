/*
 * @Author: wangdazhuang
 * @Date: 2025-02-22 13:30:34
 * @LastEditTime: 2025-02-24 14:45:51
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /soul_app/lib/views/shi_pin/common/base/shi_pin_tag_cell.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../assets/styles.dart';
import '../../../../model/tag/tags_model.dart';
import '../../../../utils/color.dart';
import '../../../../utils/extension.dart';

class ShiPinTagCell extends StatelessWidget {
  final TagsModel model;
  final int? selectedId;
  final VoidCallback? onTap;
  final bool isOldStyle;

  const ShiPinTagCell(
    this.model, {
    super.key,
    required this.selectedId,
    this.onTap,
  }) : isOldStyle = false;

  const ShiPinTagCell.oldStyle(this.model,
      {super.key, required this.selectedId, this.onTap})
      : isOldStyle = true;

  Widget _buildOldStyle(BuildContext context) => Container(
        padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 3.w),
        decoration: selectedId == model.tagsId
            ? BoxDecoration(
                borderRadius: Styles.borderRadius.all(16.w),
                color: COLOR.color_FF9000.withValues(alpha: 0.2),
              )
            : null,
        child: Text(
          model.tagsTitle,
          style: TextStyle(
            color: selectedId == model.tagsId
                ? COLOR.color_FF9000
                : COLOR.white.withValues(alpha: 0.6),
            fontSize: 13.w,
          ),
        ),
      ).onTap(onTap);

  @override
  Widget build(BuildContext context) => isOldStyle
      ? _buildOldStyle(context)
      : Container(
          width: 76.w,
          height: 30.w,
          margin: EdgeInsets.only(top: 10.w),
          alignment: Alignment.center,
          decoration: selectedId == model.tagsId
              ? BoxDecoration(
                  borderRadius: Styles.borderRadius.all(16.w),
                  color: COLOR.white.withValues(alpha: 0.2),
                )
              : BoxDecoration(
                  borderRadius: Styles.borderRadius.all(16.w),
                  color: COLOR.color_161616,
                ),
          child: Text(
            model.tagsTitle,
            style: TextStyle(
              color: selectedId == model.tagsId
                  ? COLOR.color_FF9000
                  : COLOR.white.withValues(alpha: 0.6),
              fontSize: 13.w,
            ),
          ),
        ).onTap(onTap);
}
