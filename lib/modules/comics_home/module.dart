import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:soul_app/components/ad_banner/ad_banner.dart';
import 'package:soul_app/modules/comics_list_by_classify/module.dart';
import 'package:soul_app/modules/comics_station_list/module.dart';
import 'package:soul_app/utils/color.dart';

import 'controller.dart';

class ComicsHomeModule extends GetView<ComicsHomeModuleController> {
  const ComicsHomeModule({super.key});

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
          backgroundColor: COLOR.playerThemColor,
          child: const Icon(
            Icons.arrow_upward,
            color: Colors.white,
          ),
        ),
      );
    });
  }

  Widget _buildModule(String title) {
    return switch (title) {
      "推荐" => const ComicsStationListModule(),
      _ => ComicsListByClassifyModule(
          key: ValueKey(title),
          classId: controller.comicsClassifyList
                  .firstWhere((e) => e.title == title)
                  .classId ??
              0),
    };
  }

  Widget _buildBody() {
    return Obx(() => controller.currentTitle.value.isNotEmpty
        ? _buildModule(controller.currentTitle.value)
        : const SizedBox.shrink());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: scrollToTopView(),
      body: NestedScrollView(
        controller: controller.scrollController,
        headerSliverBuilder: (context, innerBoxScrolled) {
          return [
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.only(left: 14.w, right: 14.w, top: 10.w),
                child: const AdBanner.index(),
              ),
            ),
            SliverAppBar(
              titleSpacing: 0,
              backgroundColor: Colors.black,
              pinned: true,
              floating: true,
              elevation: 0,
              forceElevated: true,
              title: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 14.w),
                alignment: Alignment.centerLeft,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Obx(() => Row(
                        children: controller.comicsClassifyList
                            .map((e) => GestureDetector(
                                  onTap: () {
                                    controller
                                        .updateCurrentTitle(e.title ?? '');
                                  },
                                  child: Obx(() {
                                    final isSelected =
                                        controller.currentTitle.value ==
                                            e.title;
                                    return Container(
                                      margin: EdgeInsets.only(right: 10.w),
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 15.w, vertical: 8.w),
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? const Color(0xff65d1cc)
                                                .withValues(alpha: 0.2)
                                            : Colors.transparent,
                                        borderRadius: BorderRadius.circular(23),
                                      ),
                                      child: Text(
                                        e.title ?? '',
                                        style: TextStyle(
                                          color: isSelected
                                              ? const Color(0xff65d1cc)
                                              : Colors.white
                                                  .withValues(alpha: 0.6),
                                          fontSize: 13.sp,
                                        ),
                                      ),
                                    );
                                  }),
                                ))
                            .toList(),
                      )),
                ),
              ),
            ),
          ];
        },
        body: _buildBody(),
      ),
    );
  }

  // @override
  // Widget build(BuildContext context) {
  //   return Obx(() => DefaultTabController(
  //       length: controller.comicsClassifyList.length,
  //       child: Scaffold(
  //         appBar: AppBar(
  //           titleSpacing: 0,
  //           backgroundColor: Colors.transparent,
  //           title: Container(
  //             width: double.infinity,
  //             padding: EdgeInsets.symmetric(horizontal: 14.w),
  //             alignment: Alignment.centerLeft,
  //             child: Obx(() => TabBar(
  //                 isScrollable: true,
  //                 tabAlignment: TabAlignment.start,
  //                 dividerHeight: 0,
  //                 dividerColor: Colors.transparent,
  //                 indicator: BoxDecoration(
  //                     color: const Color(0xffff9000).withValues(alpha: 0.2),
  //                     borderRadius: BorderRadius.circular(23)),
  //                 indicatorSize: TabBarIndicatorSize.tab,
  //                 indicatorPadding: EdgeInsets.only(
  //                     left: 5.w, right: 5.w, bottom: 7.w, top: 5.w),
  //                 labelStyle: TextStyle(
  //                     fontSize: 13.sp,
  //                     fontWeight: FontWeight.w500,
  //                     color: const Color(0xffff9000)),
  //                 unselectedLabelStyle: TextStyle(
  //                   fontSize: 13.sp,
  //                   fontWeight: FontWeight.w500,
  //                   color: Colors.white.withValues(alpha: 0.6),
  //                 ),
  //                 tabs: controller.comicsClassifyList
  //                     .map((e) => Tab(text: e.title))
  //                     .toList())),
  //           ),
  //         ),
  //         body: TabBarView(
  //             children: controller.comicsClassifyList
  //                 .map((e) => switch (e.title) {
  //                       "推荐" => const ComicsStationListModule(),
  //                       _ =>
  //                         ComicsListByClassifyModule(classId: e.classId ?? 0),
  //                     })
  //                 .toList()),
  //       )));
  // }
}
