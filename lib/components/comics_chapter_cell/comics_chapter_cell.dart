import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:soul_app/assets/assets.dart';
import 'package:soul_app/assets/styles.dart';
import 'package:soul_app/components/image_view.dart';
import 'package:soul_app/generate/app_image_path.dart';
import 'package:soul_app/routes/routes.dart';
import 'package:soul_app/utils/utils.dart';

class ComicsChapterCell extends StatelessWidget {
  final int comicsId;
  final int chapterId;
  final String title;
  final bool isInfoOnTheRight;
  final String coverImg;
  final int watchCondition;
  final int price;
  final bool isLastRead;
  final DateTime? createdAt;
  final Future<void> Function()? jumpBefore;

  static const double _defaultStyleCoverWidth = 182;

  static const double _infoOnTheRightCoverWidth = 111;

  // 默认构造函数
  const ComicsChapterCell({
    super.key,
    required this.comicsId,
    required this.title,
    required this.coverImg,
    required this.watchCondition,
    required this.price,
    required this.chapterId,
    required this.isLastRead,
    this.createdAt,
    this.jumpBefore,
  }) : isInfoOnTheRight = false;

  // 命名构造函数 - 用于创建带背景色的版本
  const ComicsChapterCell.infoOnTheRight({
    super.key,
    required this.comicsId,
    required this.title,
    required this.coverImg,
    required this.watchCondition,
    required this.createdAt,
    required this.price,
    required this.chapterId,
    required this.isLastRead,
    this.jumpBefore,
  }) : isInfoOnTheRight = true;

  double get _coverRenderRatio => isInfoOnTheRight == true
      ? (_defaultStyleCoverWidth / 104)
      : (_infoOnTheRightCoverWidth / 62);

  Widget _buildCover() {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8.r),
          child: AspectRatio(
            aspectRatio: (_coverRenderRatio).w,
            child: ImageView(
              src: coverImg,
              width: double.infinity,
            ),
          ),
        ),
        if (watchCondition == 2)
          Positioned(right: 0.w, top: 0, child: _buildWatchConditionIs2()),
      ],
    );
  }

  Widget _buildTime() {
    return Text(
      Utils.dateFmt(createdAt?.toLocal().toString() ?? ''),
      style: TextStyle(fontSize: 10.w, color: const Color(0xff999999)),
    );
  }

  Widget _buildTitle() {
    return Text(
      title,
      style: TextStyle(
        fontSize: 12.w,
        color: isLastRead ? const Color(0xffdd001b) : const Color(0xff333333),
      ),
      maxLines: isInfoOnTheRight ? 2 : 1,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildWatchConditionIs2() {
    return Container(
      width: 38.w,
      height: 18.w,
      decoration: BoxDecoration(
        borderRadius: Styles.borderRadius.mDiagonalRight,
        color: Styles.color.primaryLight,
      ),
      child: Center(
          child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(Assets.iconGold, width: 13.w, height: 13.w),
          SizedBox(width: 3.w),
          Text(
            '$price',
            style: TextStyle(
              fontSize: Styles.fontSize.xs,
              color: Styles.color.whiteText,
            ),
          )
        ],
      )),
    );
  }

  Widget _buildInfoOnTheRight() {
    return SizedBox(
      width: double.infinity,
      child: Row(
        spacing: 6.w,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(width: (_infoOnTheRightCoverWidth).w, child: _buildCover()),
          Expanded(
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTitle(),
              _buildTime(),
            ],
          )),
          if (isLastRead == true)
            Image.asset(
              AppImagePath.comics_ic_position,
              width: 10.w,
            )
        ],
      ),
    );
  }

  Widget _buildDefault() {
    return SizedBox(
      width: (_defaultStyleCoverWidth).w,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        spacing: 8.w,
        children: [
          _buildCover(),
          _buildTitle(),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        // Navigator.pop(context);

        await jumpBefore?.call();
        Get.toComicsChapterDetailByChapterId(
            comicsId: comicsId, chapterId: chapterId);
      },
      child: switch (isInfoOnTheRight) {
        true => _buildInfoOnTheRight(),
        false => _buildDefault(),
      },
    );
  }
}
