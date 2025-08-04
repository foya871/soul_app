import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:soul_app/components/image_view.dart';
import 'package:soul_app/generate/app_image_path.dart';
import 'package:soul_app/routes/routes.dart';
import 'package:soul_app/utils/extension.dart';
import 'package:soul_app/utils/utils.dart';
import 'package:soul_app/views/comics_detail/controller.dart';

import 'controller.dart';

class ComicsChapterDetailPage extends GetView<ComicsChapterDetailController> {
  ComicsChapterDetailPage(
      {super.key, required this.chapterId, required this.comicsId})
      : controllerTag = Utils.generateUniqueString("$comicsId$chapterId"),
        comicsDetailControllerTag =
            Utils.generateUniqueString(comicsId.toString());

  final int chapterId;
  final int comicsId;

  final String controllerTag;

  final String comicsDetailControllerTag;

  @override
  String? get tag => controllerTag;

  final Color themeColor = const Color(0xff65d1cc);

  Widget _buildBottomButton(
      {required VoidCallback onPressed,
      required String text,
      bool background = false}) {
    return IconButton(
        onPressed: onPressed,
        icon: Container(
          width: 90.w,
          height: 37.8.w,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: background ? themeColor : Colors.transparent,
            borderRadius: BorderRadius.circular(18.9.w),
            border:
                Border.all(color: background ? Colors.transparent : themeColor),
          ),
          child: Text(
            text,
            style: TextStyle(
                color: background ? Colors.black : themeColor, fontSize: 16.w),
          ),
        ));
  }

  Widget _buildChapterImageList() {
    return Obx(() => ListView.builder(
          itemCount: controller.chapterDetail.value.imgList?.length ?? 0,
          itemBuilder: (context, index) {
            return ImageView(
              src: controller.chapterDetail.value.imgList![index],
              minHeight: 200.w,
            );
          },
        ));
  }

  Widget _buildReasonType3() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          '您还不是全能会员哦，无法观看',
          style: TextStyle(
              color: Colors.white, fontSize: 18.w, fontWeight: FontWeight.w600),
        ),
        Text(
          '升级VIP畅看所有内容',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16.w,
          ),
        ).padding(EdgeInsets.symmetric(vertical: 10.w)),
        Image.asset(
          'assets/comics/btn_vip.png',
          width: 164.w,
          height: 36.w,
        ).onOpaqueTap(() {
          // Get.toNamed(Routes.vip);
          Get.toVip();
        })
      ],
    );
  }

  Widget _buildReasonType2() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          '此章节需要金币购买才能观看',
          style: TextStyle(
              color: Colors.white, fontSize: 18.w, fontWeight: FontWeight.w600),
        ),
        Container(
          width: 164.w,
          alignment: Alignment.center,
          height: 36.w,
          margin: EdgeInsets.only(top: 10.w),
          decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage('assets/novel/novel_gold_bg.png'))),
          child: Obx(() => Text(
                '支付${controller.chapterDetail.value.price}金币观看',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 18.w,
                    fontWeight: FontWeight.w600),
              )),
        ).onOpaqueTap(() {
          // chapterBuy();
        })
      ],
    );
  }

  Widget _buildNotCanWatch() {
    return Stack(
      children: [
        SizedBox(
          width: 400.w,
          child: Image.asset(
            AppImagePath.comics_de_bg,
            width: 400.w,
          ),
        ),
        Positioned.fill(
            child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(color: Colors.transparent),
        )),
        Positioned.fill(
          child: Obx(() => controller.chapterDetail.value.reasonType == 3
              ? _buildReasonType3()
              : _buildReasonType2()),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          // appBar: AppBar(
          //   backgroundColor: Colors.transparent,
          //   title: Obx(
          //       () => Text(controller.chapterDetail.value.chapterTitle ?? "")),
          // ),
          // body: const Column(
          //   children: [Text("data")],
          // ),
          body: NestedScrollView(
            headerSliverBuilder: (context, innerBoxScrolled) {
              return [
                SliverAppBar(
                  backgroundColor: Colors.transparent,
                  actions: [
                    IconButton(
                        onPressed: () {
                          Get.find<ComicsDetailController>(
                                  tag: comicsDetailControllerTag)
                              .bookSubmit();
                        },
                        icon: Row(
                            spacing: 3.w,
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              GetX<ComicsDetailController>(
                                  tag: comicsDetailControllerTag,
                                  builder: (controller) => Image.asset(
                                        controller.comicsDetail.value.isLike ==
                                                true
                                            ? AppImagePath.comics_ic_like_1
                                            : AppImagePath.comics_ic_like_0,
                                        width: 21.w,
                                        height: 18.w,
                                      )),
                              Text(
                                "喜欢",
                                style: TextStyle(
                                    color: Colors.white, fontSize: 16.w),
                              ),
                            ]))
                  ],
                  title: Obx(() =>
                      Text(controller.chapterDetail.value.chapterTitle ?? "")),
                ),
              ];
            },
            body: Obx(() => controller.chapterDetail.value.canWatch == false
                ? _buildNotCanWatch()
                : _buildChapterImageList()),
          ),
          bottomNavigationBar:
              Obx(() => controller.chapterDetail.value.canWatch == true
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildBottomButton(
                            onPressed: () {
                              controller.go2BeforeChapter();
                            },
                            text: "上一章",
                            background: true),
                        _buildBottomButton(
                          onPressed: () {
                            controller.showChapterList();
                          },
                          text: "目录",
                        ),
                        _buildBottomButton(
                            onPressed: () {
                              controller.go2NextChapter();
                            },
                            text: "下一章",
                            background: true),
                      ],
                    )
                  : const SizedBox.shrink())),
    );
  }
}
