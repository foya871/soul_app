import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:soul_app/assets/styles.dart';
import 'package:soul_app/components/app_bg_view.dart';
import 'package:soul_app/components/easy_button.dart';
import 'package:soul_app/components/text_view.dart';
import 'package:soul_app/generate/app_image_path.dart';
import 'package:soul_app/routes/routes.dart';
import 'package:soul_app/utils/app_utils.dart';
import 'package:soul_app/utils/color.dart';
import 'package:soul_app/utils/extension.dart';
import 'package:tuple/tuple.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../assets/assets.dart';
import '../../components/image_view.dart';
import '../../utils/utils.dart';
import 'mine_page_controller.dart';

class MinePage extends GetView<MinePageController> {
  const MinePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_161616,
      body: _bodyView(),
    );
  }

  _bodyView() {
    return Column(
      children: [
        SizedBox(
          child: VisibilityDetector(
            key: const ValueKey("mine_page"),
            onVisibilityChanged: (info) {
              if (info.visibleFraction == 1.0) {
                controller.userService.updateAll();
              }
            },
            child: Container(
              height: 1.w,
              color: COLOR.color_333333,
            ),
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                ///头部信息
                AppBar(
                  elevation: 0,
                  actions: [
                    IconButton(
                      onPressed: () => controller.onClick("设置"),
                      icon: Image.asset(
                        AppImagePath.mine_mine_setting,
                        width: 21.w,
                        height: 21.w,
                      ),
                    ),
                  ],
                  flexibleSpace: _buildbuildHeadView(),
                ),

                ///功能UI
                Container(
                  color: COLOR.color_161616,
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Column(
                    children: [
                      10.verticalSpace,
                      _buildFunctionView(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  ///头部信息
  _buildbuildHeadView() {
    return SizedBox(
      height: 240.w,
      child: Stack(
        children: [
          //头部背景
          _buildHeadBgView(),
          // //用户信息
          Positioned(
            top: 80.w,
            left: 0,
            right: 0,
            child: _buildUserInfoView(),
          ),

          ///会员信息
          Positioned(
              left: 14.w,
              right: 14.w,
              bottom: 0,
              child: GestureDetector(
                onTap: () => controller.onClick("VIP"),
                child: Container(
                  height: 70.w,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(AppImagePath.mine_mine_vip_bg),
                      fit: BoxFit.fill,
                    ),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 8.w),
                  child: Obx(
                    () => Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // ImageView(
                        //   src: AppImagePath.mine_mine_vip_logo,
                        //   width: 58.w,
                        //   height: 43.8.w,
                        // ),

                        Container(
                            margin: EdgeInsets.only(left: 68.w),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextView(
                                  text: '会员中心',
                                  fontSize: 15.w,
                                  color: COLOR.color_F3C5A7,
                                  textAlign: TextAlign.start,
                                ),
                                TextView(
                                  text: controller.userService.isVIP
                                      ? '到期时间：${Utils.dateFmt(controller.userService.user.expiredVip!, [
                                              "yyyy",
                                              "/",
                                              "mm",
                                              "/",
                                              "dd"
                                            ])}'
                                      : '开通会员，畅看海量视频',
                                  fontSize: 14.w,
                                  color: COLOR.color_F3C5A7,
                                  textAlign: TextAlign.start,
                                ),
                              ],
                            )),
                        AppBgView(
                          width: 76.w,
                          height: 32.w,
                          decoration: BoxDecoration(
                            color: COLOR.color_FABC8A,
                            borderRadius: BorderRadius.circular(15.w),
                          ),
                          text: controller.userService.isVIP ? "升级会员" : "立即开通",
                          textColor: COLOR.color_8d5527,
                        ),
                      ],
                    ),
                  ),
                ),
              )),
        ],
      ),
    );
  }

  ///头部背景
  _buildHeadBgView() {
    return Stack(
      children: [
        ImageView(
          src: AppImagePath.mine_mine_bg,
          width: double.infinity,
          height: 120.w,
          fit: BoxFit.fill,
        ),
        Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              height: 27.w,
              decoration: BoxDecoration(
                  color: COLOR.color_161616,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(16.w),
                      topRight: Radius.circular(16.w))),
            ))
      ],
    );
  }

  ///用户信息
  _buildUserInfoView() {
    return Container(
      padding: EdgeInsets.only(left: 14.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Obx(
                () => Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(32.w)),
                    border: Border.all(color: COLOR.white, width: 1.5.w),
                  ),
                  child: ImageView(
                    src: "${controller.userService.user.logo}",
                    width: 64.w,
                    height: 64.w,
                    fit: BoxFit.cover,
                    borderRadius: BorderRadius.circular(43.w),
                    defaultPlace: Assets.avatarplaceholer,
                  ).onTap(() {
                    final account = controller.userService.user.account ?? '';
                    if (account.isEmpty) {
                      Get.toNamed(Routes.loginregist);
                      return;
                    }
                    Get.toNamed(Routes.edituserinfo);
                  }),
                ),
              ),
              10.horizontalSpace,
              Obx(() => TextView(
                    text: controller.userService.user.nickName ?? '游客0000',
                    fontSize: 18.w,
                    color: COLOR.white,
                    maxLines: 1,
                    fontWeight: FontWeight.w500,
                    overflow: TextOverflow.ellipsis,
                  )),
              Obx(() {
                final isVip = controller.userService.isVIP ||
                    controller.userService.isForbiddenVip;
                if (isVip) {
                  return ImageView(
                    src: controller.userService.isForbiddenVip
                        ? AppImagePath.mine_vip_card_id_area
                        : AppUtils.getVipTypeToImagePath(
                            controller.userService.user.vipStatus ?? 0),
                    height: 17.w,
                    fit: BoxFit.fitHeight,
                  ).marginLeft(5.w);
                }
                return const SizedBox.shrink();
              }),
            ],
          ),
          5.verticalSpace,
        ],
      ),
    );
  }

  ///我的  相关的
  _buildFunctionView() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.only(top: 14.w),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4, crossAxisSpacing: 9, mainAxisSpacing: 2),
      itemCount: controller.myFunctions.length,
      itemBuilder: (BuildContext context, int index) {
        Tuple2 tuple = controller.myFunctions[index];
        return _buildFunctionItemView(tuple, Size(28.w, 28.w), 12.w);
      },
    );
  }

  _buildFunctionItemView(Tuple2 tuple, Size size, double textSize) {
    return GestureDetector(
      onTap: () => controller.onClick(tuple.item2),
      child: Container(
        width: 76.w,
        height: 70.w,
        // decoration: const BoxDecoration(
        //   image: DecorationImage(
        //     image: AssetImage(AppImagePath.mine_bg_function),
        //   ),
        // ),
        child: Stack(
          children: [
            Positioned.fill(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    tuple.item1,
                    // width: size.width,
                    // height: size.height,
                  ),
                  // 5.verticalSpace,
                  // TextView(
                  //   text: tuple.item2,
                  //   fontSize: textSize,
                  //   color: COLOR.white,
                  // ),
                ],
              ),
            ),
            if (tuple.item2 == '我的消息')
              Positioned(
                right: 0,
                top: 0,
                child: Obx(() {
                  final num = controller.userService.user.noticeNotReadNum ?? 0;
                  if (num == 0) return const SizedBox.shrink();
                  return EasyButton.child(
                    Text(
                      '$num',
                      style: kTextStyle(Colors.black, fontsize: 10.w),
                    ),
                    width: 16.w,
                    height: 16.w,
                    borderRadius: BorderRadius.circular(8.w),
                    backgroundColor: COLOR.themeSelectedColor,
                    // padding: EdgeInsets.symmetric(horizontal: 2.w),
                  );
                }),
              ),
          ],
        ),
      ),
    );
  }
}
