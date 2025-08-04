import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:soul_app/components/ad/ad.dart';
import 'package:soul_app/components/ad_banner/insert_ad.dart';
import 'package:soul_app/components/app_bg_view.dart';
import 'package:soul_app/components/no_more/no_more.dart';
import 'package:soul_app/components/text_view.dart';
import 'package:soul_app/model/novel/novel_classify_model.dart';
import 'package:soul_app/utils/color.dart';
import 'package:soul_app/utils/enum.dart';
import 'package:soul_app/utils/extension.dart';
import 'package:soul_app/views/entertainment/novel/novel_item_view.dart';

import '../../../components/ad_banner/ad_banner.dart';
import '../../../components/no_more/no_data.dart';
import '../../../components/custom_header_delegate_view.dart';
import '../../../model/novel/novel_model.dart';
import '../../../model/novel/novel_tag_model.dart';
import 'novel_page_controller.dart';

class NovelPage extends GetView<NovelPageController> {
  const NovelPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildBodyView(),
      floatingActionButton: scrollToTopView(),
    );
  }

  Widget _buildBodyView() {
    return EasyRefresh.builder(
      controller: controller.refreshController,
      refreshOnStart: true,
      onRefresh: () => controller.getHttpData(isRefresh: true),
      onLoad: () => controller.getHttpData(isRefresh: false),
      childBuilder: (context, physics) {
        return CustomScrollView(
          controller: controller.scrollController, // Attach ScrollController
          physics: physics,
          slivers: [
            10.verticalSpace.sliver,
            const AdBanner.index().baseMarginHorizontal.sliver,
            23.verticalSpace.sliver,
            SliverPersistentHeader(
              pinned: true,
              delegate: CustomHeaderDelegate(
                child: _buildFilterView(),
                maxHeight: 80.h,
                minHeight: 80.h,
              ),
            ),
            23.verticalSpace.sliver,
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: 14.w),
              sliver: PagedSliverGrid(
                addAutomaticKeepAlives: true,
                pagingController: controller.pagingControllers,
                builderDelegate: PagedChildBuilderDelegate<dynamic>(
                  firstPageProgressIndicatorBuilder: (context) =>
                      const SizedBox.shrink(),
                  newPageProgressIndicatorBuilder: (context) =>
                      const SizedBox.shrink(),
                  noMoreItemsIndicatorBuilder: (context) => const NoMore(),
                  noItemsFoundIndicatorBuilder: (context) => const NoData(),
                  itemBuilder: (context, item, index) {
                    if (item is NovelModel) {
                      return NovelItemView(
                        fictionId: item.fictionId ?? 0,
                        novelName: item.fictionTitle ?? "",
                        coverImage: item.coverImg ?? '',
                      );
                    }
                    return InsertAd(
                      adress: AdApiType.THREE_COLUMN_WATERFALL_VERTICAL,
                      height: 180.w,
                    );
                  },
                ),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 20.w,
                  crossAxisSpacing: 8.w,
                  childAspectRatio: 106.w / 187.w,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  ///筛选
  _buildFilterView() {
    return Container(
      color: COLOR.color_161616,
      child: Column(
        children: [
          10.verticalSpace,
          Obx(() => _buildFilterItemRowView(
                "综合排序：",
                controller.sorts,
                controller.sortsSelectedIndex.value,
                (index) {
                  controller.sortsSelectedIndex.value = index;
                  controller.currentSortingId = index + 1;
                  controller.getHttpData(isRefresh: true);
                },
              )),
          20.verticalSpace,
          Obx(() => _buildFilterItemRowView(
                "全部类型：",
                controller.classifys,
                controller.classifySelectedIndex.value,
                (index) {
                  controller.classifySelectedIndex.value = index;
                  var classify = controller.classifys[index];
                  controller.currentClassifyId = classify.classId ?? 0;
                  controller.getHttpData(isRefresh: true);
                },
              )),
        ],
      ).marginLeft(14.w),
    );
  }

  Widget _buildFilterItemRowView(String title, List<dynamic> list,
      int selectedIndex, Function(int) onChanged) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        TextView(
          text: title,
          color: COLOR.color_65d1cc,
          fontSize: 13.sp,
          fontWeight: FontWeight.w500,
        ),
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: list.asMap().entries.map((item) {
                final index = item.key;
                final option = item.value;
                final isSelected = selectedIndex == index;
                return AppBgView(
                  height: 24.w,
                  radius: 12.w,
                  backgroundColor: isSelected
                      ? COLOR.color_65d1cc.withValues(alpha: 0.2)
                      : COLOR.transparent,
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  text: option is NovelClassifyModel || option is NovelTagModel
                      ? option.title
                      : option,
                  textSize: 13.sp,
                  textColor: isSelected
                      ? COLOR.color_65d1cc
                      : COLOR.white.withValues(alpha: 0.6),
                  onTap: () => onChanged(index),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }

  ///回到顶部
  scrollToTopView() {
    return Obx(() {
      return Visibility(
        visible: controller.showBackToTop.value,
        child: FloatingActionButton(
          onPressed: () {
            controller.scrollController.animateTo(
              0,
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeInOut,
            );
          },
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
