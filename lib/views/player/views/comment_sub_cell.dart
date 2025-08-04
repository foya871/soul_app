/*
 * @Author: wangdazhuang
 * @Date: 2024-08-29 09:05:46
 * @LastEditTime: 2025-06-18 09:13:48
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /soul_app/lib/views/player/views/comment_sub_cell.dart
 */
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:flutter/material.dart';
import 'package:soul_app/utils/extension.dart';

import '../../../assets/styles.dart';
import '../../../components/circle_image.dart';
import '../../../components/text_view.dart';
import '../../../generate/app_image_path.dart';
import '../../../model/comment/comment_model.dart';
import '../../../utils/color.dart';
import '../../../utils/utils.dart';

class CommentSubCell extends StatefulWidget {
  final CommentModel model;
  final void Function(CommentModel) tap;
  final void Function(CommentModel) likeTap;

  const CommentSubCell(
      {super.key,
      required this.model,
      required this.tap,
      required this.likeTap});

  @override
  State<StatefulWidget> createState() {
    return CommentSubCellState();
  }
}

class CommentSubCellState extends State<CommentSubCell> {
  CommentModel get model => widget.model;

  ///名称
  String get name {
    var nick = model.creator?.nickName ?? '';
    if (nick.isEmpty) nick = model.nickName;
    return nick;
  }

  Color get white60 => Colors.white.withValues(alpha: 0.6);

  Widget _buildLogo() => CircleImage.network(model.logo, size: 25.w);

  Widget _buildLikeAndReply() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(
                model.isLike
                    ? AppImagePath.community_like_s
                    : AppImagePath.community_like,
                width: 18.w,
                height: 18.w)
            .onOpaqueTap(() => widget.likeTap(model)),
        8.verticalSpace,
        TextView(
            text: Utils.numFmt(model.fakeLikes),
            color: white60,
            fontSize: 12.w),
        Text('回复', style: kTextStyle(COLOR.color_A1A1A1, fontsize: 12.w))
            .marginLeft(20.w)
            .onOpaqueTap(() {
          widget.tap(model);
        }),
      ],
    );
  }

  _buildRight() {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              TextView(text: name, color: Colors.white, fontSize: 12.w),
              5.horizontalSpace,
              TextView(
                  text: Utils.dateAgo(model.createdAt),
                  color: Colors.white,
                  fontSize: 12.w),
            ],
          ),
          5.verticalSpaceFromWidth,
          TextView(text: model.content, color: white60, fontSize: 12.w),
          8.verticalSpaceFromWidth,
          _buildLikeAndReply(),
        ],
      ).marginLeft(10.w),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLogo(),
        _buildRight(),
      ],
    ).onTap(() {
      widget.tap(model);
    }).marginBottom(13.w);
  }
}
