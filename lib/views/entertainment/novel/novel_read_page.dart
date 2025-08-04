import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:soul_app/components/app_bg_view.dart';
import 'package:soul_app/components/diolog/dialog.dart';
import 'package:soul_app/components/image_view.dart';
import 'package:soul_app/generate/app_image_path.dart';
import 'package:soul_app/model/novel/novel_model.dart';
import 'package:soul_app/utils/color.dart';
import 'package:soul_app/utils/extension.dart';

import '../../../components/text_view.dart';
import 'novel_item_view.dart';
import 'novel_read_page_controller.dart';

class NovelReadPage extends StatefulWidget {
  const NovelReadPage({super.key});

  @override
  State<NovelReadPage> createState() => _NovelReadPageState();
}

class _NovelReadPageState extends State<NovelReadPage> {
  final controller = Get.find<NovelReadPageController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBarView(),
      backgroundColor: COLOR.color_111,
      body: _buildBodyView(),
      floatingActionButton: scrollToTopView(),
    );
  }

  _buildAppBarView() {
    return AppBar(
      backgroundColor: COLOR.color_161616,
      title: Obx(() => TextView(
            text: controller.novelDetail.value.fictionTitle ?? "",
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          )),
      actions: [
        Obx(() => Row(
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
            ).onOpaqueTap(() => controller.novelFavoriteOrCancel())),
        14.horizontalSpace,
      ],
    );
  }

  _buildBodyView() {
    return SingleChildScrollView(
      controller: controller.scrollController,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          5.verticalSpace,
          _buildNovelContentView(),
          30.verticalSpace,
          _buildChapterAndNextView(),
          20.verticalSpace,
          TextView(
            text: '猜你喜欢',
            color: COLOR.white,
            fontSize: 16.w,
            fontWeight: FontWeight.w600,
          ),
          14.verticalSpace,
          _buildNovelRecommendView(),
        ],
      ),
    ).marginHorizontal(14.w);
  }

  ///小说内容
  _buildNovelContentView() {
    return Obx(
      () => ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        itemCount: controller.novelContents.length,
        itemBuilder: (context, index) {
          return TextView(
            text: controller.novelContents[index],
            color: COLOR.white.withValues(alpha: 0.6),
            fontSize: 14.w,
          );
        },
      ),
    );
  }

  ///目录和下一章
  _buildChapterAndNextView() {
    return Row(
      children: [
        Expanded(
          child: AppBgView(
            height: 38.w,
            radius: 19.w,
            border: Border.all(color: COLOR.color_65d1cc, width: 1.w),
            text: '目录',
            textColor: COLOR.color_65d1cc,
            textSize: 16.w,
            onTap: () {
              Get.bottomSheet(
                isScrollControlled: true, // Required for custom height
                backgroundColor: COLOR.color_232323,
                _buildNovelChapterView(),
              );
            },
          ),
        ),
        14.horizontalSpace,
        Expanded(
          child: AppBgView(
            height: 38.w,
            radius: 19.w,
            backgroundColor: COLOR.color_65d1cc,
            text: '下一章',
            textColor: COLOR.black,
            textSize: 16.w,
            onTap: () {
              if (controller.chapters.length > 1 &&
                  controller.currentChapterIndex.value ==
                      controller.chapters.length - 1) {
                showToast('已经是最后一章了');
              } else {
                controller.currentChapterIndex.value =
                    controller.currentChapterIndex.value + 1;
                controller.getNovelChapterDetails(isShowLoading: true);
              }
            },
          ),
        ),
      ],
    );
  }

  ///目录
  _buildNovelChapterView() {
    return SizedBox(
      height: Get.height * 0.7,
      child: Column(
        children: [
          14.verticalSpace,
          Container(color: COLOR.color_404040, height: 4.w, width: 100.w),
          20.verticalSpace,
          TextView(
            text: controller.novelDetail.value.fictionTitle ?? "",
            color: COLOR.white,
            fontSize: 18.w,
            fontWeight: FontWeight.w500,
          ),
          5.verticalSpace,
          TextView(
            text: '共${controller.chapters.length}章',
            color: COLOR.white,
            fontSize: 12.w,
          ),
          10.verticalSpace,
          Expanded(
            child: ListView.separated(
              itemCount: controller.chapters.length,
              itemBuilder: (BuildContext context, int index) {
                return _buildChapterItemView(index);
              },
              separatorBuilder: (BuildContext context, int index) => Container(
                color: COLOR.white.withValues(alpha: 0.1),
                height: 1.w,
              ),
            ),
          ),
        ],
      ),
    );
  }

  _buildChapterItemView(int index) {
    var chapter = controller.chapters[index];
    return GestureDetector(
      onTap: () {
        if (controller.currentChapterIndex.value == index) {
          Get.back();
          return;
        }
        controller.currentChapterIndex.value = index;
        controller.getNovelChapterDetails(isShowLoading: true);
        Get.back();
      },
      child: Row(
        children: [
          TextView(
            text: '第${index + 1}章',
            color: COLOR.white.withValues(alpha: 0.6),
            fontSize: 14.w,
          ),
          14.horizontalSpace,
          Expanded(
            child: TextView(
                text: chapter.chapterTitle ?? "",
                color: COLOR.white.withValues(alpha: 0.6),
                fontSize: 14.w),
          ),

          ///当前位置
          Visibility(
            visible: controller.currentChapterIndex.value == index,
            child: Icon(
              Icons.location_on,
              color: COLOR.color_65d1cc,
              size: 16.w,
            ),
          ),
        ],
      ).marginSymmetric(horizontal: 16.w, vertical: 14.w),
    );
  }

  ///猜你喜欢
  _buildNovelRecommendView() {
    return Obx(() => GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 20.w,
            crossAxisSpacing: 8.w,
            childAspectRatio: 106.w / 187.w,
          ),
          itemCount: controller.recommends.length,
          itemBuilder: (BuildContext context, int index) {
            NovelModel model = controller.recommends[index];
            return NovelItemView(
              fictionId: model.fictionId ?? 0,
              novelName: model.fictionTitle ?? "",
              coverImage: model.coverImg ?? "",
            ); // Replace with your data
          },
        ));
  }

  ///回到顶部
  scrollToTopView() {
    return Obx(() {
      return Visibility(
        visible: controller.showBackToTop.value,
        child: FloatingActionButton(
          onPressed: () => controller.scrollToTop(),
          backgroundColor: COLOR.color_65d1cc,
          child: const Icon(
            Icons.arrow_upward,
            color: Colors.white,
          ),
        ),
      );
    });
  }
}
