import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:soul_app/components/ad/ad.dart';
import 'package:soul_app/components/app_bg_view.dart';
import 'package:soul_app/components/image_view.dart';
import 'package:soul_app/components/no_more/no_more.dart';
import 'package:soul_app/components/text_view.dart';
import 'package:soul_app/model/game/game_classify_model.dart';
import 'package:soul_app/model/game/game_model.dart';
import 'package:soul_app/routes/routes.dart';
import 'package:soul_app/utils/color.dart';
import 'package:soul_app/utils/extension.dart';
import 'package:soul_app/utils/utils.dart';

import '../../../components/ad_banner/ad_banner.dart';
import '../../../components/ad_banner/insert_ad.dart';
import '../../../components/no_more/no_data.dart';
import '../../../components/custom_header_delegate_view.dart';
import '../../../utils/enum.dart';
import 'game_page_controller.dart';

class GamePage extends GetView<GamePageController> {
  const GamePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_161616,
      body: _buildBodyView(),
      floatingActionButton: scrollToTopView(),
    );
  }

  Widget _buildBodyView() {
    return EasyRefresh.builder(
      controller: controller.refreshController,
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
              sliver: PagedSliverList.separated(
                pagingController: controller.pagingControllers,
                addAutomaticKeepAlives: true,
                builderDelegate: PagedChildBuilderDelegate<GameModel>(
                  firstPageProgressIndicatorBuilder: (context) =>
                      const SizedBox.shrink(),
                  newPageProgressIndicatorBuilder: (context) =>
                      const SizedBox.shrink(),
                  noMoreItemsIndicatorBuilder: (context) => const NoMore(),
                  noItemsFoundIndicatorBuilder: (context) => const NoData(),
                  itemBuilder: (context, item, index) =>
                      controller.interval != 0 &&
                              controller.interval == index + 1
                          ? Column(
                              children: [
                                _buildItemView(item),
                                14.verticalSpace,
                                InsertAd(adress: AdApiType.ONE_COLUMN_WATERFALL_VERTICAL),
                              ],
                            )
                          : _buildItemView(item),
                ),
                separatorBuilder: (context, index) => 14.verticalSpace,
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
                controller.gameClassify,
                controller.currentClassifyIndex.value,
                (index) {
                  controller.currentClassifyIndex.value = index;
                  controller.getHttpData(
                    isRefresh: true,
                  );
                },
              )),
          20.verticalSpace,
          Obx(() => _buildFilterItemRowView(
                controller.type,
                controller.currentTypeIndex.value,
                (index) {
                  controller.currentTypeIndex.value = index;
                  controller.getHttpData(isRefresh: true);
                },
              )),
        ],
      ).marginLeft(14.w),
    );
  }

  Widget _buildFilterItemRowView(
      List<dynamic> list, int selectedIndex, Function(int) onChanged) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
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
                text: option is GameClassifyModel
                    ? option.gameCollectionName
                    : option.$1,
                textSize: 13.sp,
                textColor: isSelected
                    ? COLOR.color_65d1cc
                    : COLOR.white.withValues(alpha: 0.6),
                onTap: () => onChanged(index),
              );
            }).toList(),
          ),
        )),
      ],
    );
  }

  _buildItemView(GameModel item) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 186.w,
          child: Stack(
            children: [
              ImageView(
                src: item.coverPicture ?? '',
                width: double.infinity,
                height: 186.w,
                fit: BoxFit.fill,
                borderRadius: BorderRadius.circular(6.w),
              ),
              Positioned(
                top: 0.w,
                left: 0.w,
                right: 0.w,
                child: Row(
                  children: [
                    AppBgView(
                      height: 24.w,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(6.w),
                        bottomRight: Radius.circular(6.w),
                      ),
                      backgroundColor: Colors.grey.withValues(alpha: 0.4),
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      text: '${Utils.numFmt(item.buyNum ?? 0)}解锁',
                      textSize: 11.sp,
                      textColor: COLOR.white,
                    ),
                    const Spacer(),
                    if (item.hostType != null && item.hostType!.isNotEmpty)
                      AppBgView(
                        height: 24.w,
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(6.w),
                          bottomLeft: Radius.circular(6.w),
                        ),
                        backgroundColor: COLOR.color_65d1cc,
                        padding: EdgeInsets.symmetric(horizontal: 10.w),
                        text: controller.getHotType(item.hostType ?? []),
                        textSize: 11.sp,
                        textColor: COLOR.black,
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
        8.verticalSpace,
        TextView(
          text: item.gameName ?? '',
          color: COLOR.white,
          fontSize: 12.sp,
          fontWeight: FontWeight.w500,
        ),
      ],
    ).onOpaqueTap(() =>
        Get.toNamed(Routes.engagementGameDetail, arguments: item.gameId ?? 0));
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
