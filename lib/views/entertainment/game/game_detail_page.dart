import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:soul_app/components/app_bg_view.dart';
import 'package:soul_app/components/image_view.dart';
import 'package:soul_app/components/text_view.dart';
import 'package:soul_app/utils/color.dart';
import 'package:soul_app/utils/extension.dart';
import 'package:soul_app/utils/logger.dart';

import '../../../generate/app_image_path.dart';
import '../../../utils/utils.dart';
import 'game_detail_page_controller.dart';
import 'game_guide_page.dart';

class GameDetailPage extends GetView<GameDetailPageController> {
  const GameDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_111,
      body: Column(
        children: [
          Expanded(child: _buildBodyView()),
          _buildBuyView(),
          30.verticalSpace,
        ],
      ),
    );
  }

  _buildBodyView() {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildAppBarView(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              14.verticalSpace,
              Obx(() =>
                  _buildTitleView(controller.gameDetail.value.gameName ?? "")),
              14.verticalSpace,
              _buildVersionAndFavoriteView(),
              20.verticalSpace,
              _buildSubTitleView("游戏预览"),
              14.verticalSpace,
              _buildGamePreviewView(),
              20.verticalSpace,
              _buildGameDescriptionTitle(),
              14.verticalSpace,
              Obx(() => TextView(
                  text: controller.gameDetail.value.gameIntroduction ?? "",
                  color: COLOR.white.withValues(alpha: 0.6),
                  fontSize: 14.w,
                  textAlign: TextAlign.start))
            ],
          ).marginHorizontal(14.w),
          80.verticalSpace,
        ],
      ),
    );
  }

  ///封面
  _buildAppBarView() {
    return AppBar(
      flexibleSpace: SizedBox(
        height: 203.h,
        child: Obx(
          () => Stack(
            children: [
              ImageView(
                src: controller.gameDetail.value.coverPicture ?? "",
                height: 203.h,
                width: double.infinity,
                fit: BoxFit.fill,
              ),
              Positioned(
                left: 0.w,
                right: 0.w,
                bottom: 0.w,
                child: Container(
                  height: 23.h,
                  color: COLOR.transparent.withValues(alpha: 0.4),
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  child: Row(
                    children: [
                      TextView(
                        text:
                            '${Utils.numFmt(controller.gameDetail.value.buyNum ?? 0)}解锁',
                        color: COLOR.white,
                        fontSize: 11.sp,
                      ),
                      const Spacer(),
                      if (controller.gameDetail.value.hostType != null &&
                          controller.gameDetail.value.hostType!.isNotEmpty)
                        TextView(
                          text: controller.getHotType(
                              controller.gameDetail.value.hostType ?? []),
                          color: COLOR.white,
                          fontSize: 11.sp,
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  ///游戏标题
  _buildTitleView(String title) {
    return TextView(
      text: title,
      color: COLOR.white,
      fontSize: 12.w,
      fontWeight: FontWeight.w500,
      textAlign: TextAlign.start,
    );
  }

  ///版本和是否收藏
  _buildVersionAndFavoriteView() {
    return Obx(() => Row(
          children: [
            TextView(
              text: "v${controller.gameDetail.value.gameVersion ?? ""}",
              color: COLOR.color_B0B0B0,
              fontSize: 14.w,
              fontWeight: FontWeight.w500,
            ),
            const Spacer(),
            Row(
              children: [
                Row(
                  children: [
                    ImageView(
                      src: controller.isFavorite.value
                          ? AppImagePath.player_like_y
                          : AppImagePath.player_like,
                      width: 21.w,
                      height: 18.w,
                      fit: BoxFit.fill,
                    ),
                    10.horizontalSpace,
                    TextView(
                      text: controller.isFavorite.value ? '已收藏' : '未收藏',
                      fontSize: 14.w,
                      color: controller.isFavorite.value
                          ? COLOR.color_65d1cc
                          : COLOR.white.withValues(alpha: 0.8),
                    )
                  ],
                ).onOpaqueTap(() => controller.toggleFavorite()),
              ],
            )
          ],
        ));
  }

  ///小标题
  _buildSubTitleView(String title) {
    return TextView(
      text: title,
      color: COLOR.white,
      fontSize: 16.w,
      fontWeight: FontWeight.w500,
    );
  }

  ///游戏预览
  _buildGamePreviewView() {
    return SizedBox(
      height: 74.w,
      child: Obx(() => ListView.separated(
            scrollDirection: Axis.horizontal,
            shrinkWrap: true,
            itemCount: controller.gamePics.length,
            padding: EdgeInsets.zero,
            itemBuilder: (context, index) {
              var item = controller.gamePics[index];
              return AppBgView(
                border: Border.all(color: COLOR.color_959595, width: 1.w),
                radius:6.w,
                child: ImageView(
                  src: item,
                  width: 132.w,
                  height: 74.w,
                  fit: BoxFit.fill,
                  borderRadius: BorderRadius.circular(6.w),
                ),
              );
            },
            separatorBuilder: (context, index) => 10.horizontalSpace,
          )),
    );
  }

  ///游戏简介标题
  _buildGameDescriptionTitle() {
    return Row(
      children: [
        _buildSubTitleView("游戏简介"),
        25.horizontalSpace,
        Row(
          children: [
            TextView(
              text: "新手攻略",
              color: COLOR.color_65d1cc,
              fontSize: 16.w,
              fontWeight: FontWeight.w500,
              decoration: TextDecoration.underline,
              decorationColor: COLOR.color_65d1cc,
            ),
            3.horizontalSpace,
            Icon(Icons.info_sharp, color: COLOR.color_65d1cc, size: 16.w),
          ],
        ).onOpaqueTap(() => Get.to(const GameGuidePage()))
      ],
    );
  }

  _buildBuyView() {
    return Obx(() => controller.isUnlock.value
        ? Row(
            children: [
              Expanded(
                child: ImageView(
                  src: AppImagePath.comics_game_download_android,
                  width: double.infinity,
                  height: 38.w,
                  fit: BoxFit.fill,
                ).onOpaqueTap(() => controller.copyUrl(1, '安卓')),
              ),
              16.horizontalSpace,
              Expanded(
                child: ImageView(
                  src: AppImagePath.comics_game_download_pc,
                  width: double.infinity,
                  height: 38.w,
                  fit: BoxFit.fill,
                ).onOpaqueTap(() => controller.copyUrl(2, 'PC')),
              ),
              16.horizontalSpace,
              Expanded(
                child: ImageView(
                  src: AppImagePath.comics_game_download_ios,
                  width: double.infinity,
                  height: 38.w,
                  fit: BoxFit.fill,
                ).onOpaqueTap(() => controller.copyUrl(3, 'iOS')),
              ),
            ],
          ).marginHorizontal(14.w)
        : AppBgView(
            height: 40.w,
            radius: 20.w,
            backgroundColor: COLOR.color_65d1cc,
            margin: EdgeInsets.symmetric(horizontal: 14.w),
            text: "${controller.gameDetail.value.priceGold ?? 0}金币 解锁游戏",
            textColor: COLOR.black,
            textSize: 16.w,
            fontWeight: FontWeight.w500,
            onTap: () => controller.buyGame(),
          ));
  }
}
