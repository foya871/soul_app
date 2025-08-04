import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:soul_app/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:soul_app/generate/app_image_path.dart';
import 'package:soul_app/routes/routes.dart';
import 'package:soul_app/utils/ad_jump.dart';
import 'package:soul_app/utils/color.dart';
import 'package:soul_app/utils/extension.dart';
import 'package:soul_app/views/ai/ai_web_view.dart';
import 'package:soul_app/views/entertainment/novel/novel_page.dart';

import '../../modules/comics_home/module.dart';
import 'controller.dart';
import 'game/game_page.dart';

class EntertainmentPage extends GetView<EntertainmentController> {
  const EntertainmentPage({super.key});

  Widget _buildCurrentPageTitle() {
    return GestureDetector(
      onTap: () {
        Get.toSearchPage();
      },
      child: Padding(
        padding: EdgeInsets.only(left: 10.w),
        child: Container(
          width: double.infinity,
          height: 36.w,
          padding: EdgeInsets.only(left: 10.w),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(18.w),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            spacing: 10.w,
            children: [
              Image.asset(
                AppImagePath.icon_ic_search,
                width: 17.w,
              ),
              Expanded(
                child: Text(
                  "请输入搜索内容",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildCurrentPageActions() {
    return [
      IconButton(
          onPressed: () {
            jump2Ai();
          },
          icon: Image.asset(
            AppImagePath.icon_ic_ai,
            width: 29.w,
            height: 32.w,
          )),
      IconButton(
        onPressed: () {
          Get.toVip();
        },
        icon: Image.asset(
          AppImagePath.icon_ic_vip,
          width: 29.w,
          height: 32.w,
        ),
      ),
      SizedBox(
        width: 10.w,
      )
    ];
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: controller.entertainmentTabList.length,
      child: Scaffold(
        backgroundColor: COLOR.color_161616,
        appBar: AppBar(
            backgroundColor: COLOR.color_161616,
            titleSpacing: 0,
            title: _buildCurrentPageTitle(),
            actions: _buildCurrentPageActions(),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(46),
              child: TabBar(
                isScrollable: true,
                dividerColor: COLOR.color_161616,
                tabAlignment: TabAlignment.start,
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                tabs: controller.entertainmentTabList
                    .map((e) => Tab(text: e))
                    .toList(),
                labelColor: Colors.white,
                unselectedLabelColor: Colors.white.withValues(alpha: 0.5),
                labelStyle: TextStyle(
                  fontSize: 17.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
                unselectedLabelStyle: TextStyle(
                  fontSize: 17.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.white.withValues(alpha: 0.6),
                ),
                indicator: EasyFixedIndicator(
                    color: COLOR.themeSelectedColor, width: 20.w, height: 3.w),
              ),
            )),
        body: NestedScrollView(
          floatHeaderSlivers: false,
          headerSliverBuilder: (context, innerBoxScrolled) {
            return [
              // SliverPersistentHeader(
              //   pinned: false, // 是否固定顶部
              //   floating: false, // 是否允许悬浮
              //   delegate:
              //       EntertainmentPageSearchSliverPersistentHeaderDelegate(),
              // ),
            ];
          },
          body: TabBarView(
            children: controller.entertainmentTabList
                .map((e) => switch (e) {
                      EntertainmentController.comics =>
                        const ComicsHomeModule(),
                      EntertainmentController.adultGame =>
                        const GamePage().keepAlive,
                      EntertainmentController.adultNovel =>
                        const NovelPage().keepAlive,
                      EntertainmentController.ai => const AiWebView().keepAlive,
                      _ => Container(),
                    })
                .toList(),
          ),
        ),
      ),
    );
  }
}
