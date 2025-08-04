import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../components/image_view.dart';
import '../../../components/text_view.dart';
import '../../../generate/app_image_path.dart';
import '../../../utils/color.dart';
import '../../components/comics_cell/comics_cell.dart';
import '../../components/community_cell/community_cell.dart';
import '../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../entertainment/novel/novel_item_view.dart';
import 'search_result_page_controller.dart';

import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import '../../../components/short_widget/video_base_cell.dart';

class SearchResultPage extends GetView<SearchResultPageController> {
  const SearchResultPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Column(
        children: [
          _buildTabBar(),
          Expanded(
            child: TabBarView(
              controller: controller.tabController,
              children: [
                _buildBodyView(0),
                _buildBodyView(1),
                _buildBodyView(2),
                _buildBodyView(3),
                _buildBodyView(4),
              ],
            ),
          ),
        ],
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      titleSpacing: 0,
      title: GestureDetector(
        onTap: Get.back,
        child: Container(
          decoration: BoxDecoration(
            color: COLOR.color_3B3B3B.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(16.w),
          ),
          height: 32.w,
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: Row(
            children: [
              ImageView(
                src: AppImagePath.search_ic_search,
                width: 15.w,
              ),
              Expanded(
                child: SizedBox(
                  height: 30.w,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      child: TextView(
                        text: controller.keyWord,
                        fontSize: 14.w,
                        color: COLOR.white,
                      ),
                    ),
                  ),
                ),
              ),
              10.horizontalSpace,
            ],
          ),
        ),
      ),
    );
  }

  _buildTabBar() {
    final style = TextStyle(fontSize: 15.w);
    return Container(
      alignment: Alignment.centerLeft,
      child: TabBar(
        controller: controller.tabController,
        tabs: controller.tabs.map((e) {
          return Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w), // 减小左右间距
            child: Tab(text: e.$1),
          );
        }).toList(),
        isScrollable: true,
        indicatorColor: Colors.transparent,
        tabAlignment: TabAlignment.center,
        labelColor: COLOR.white,
        labelStyle: style.copyWith(fontWeight: FontWeight.bold),
        // 可选：增强选中标签可读性
        unselectedLabelStyle: style,
        indicator: EasyFixedIndicator(
            color: COLOR.themeSelectedColor, width: 20.w, height: 3.w),
        dividerHeight: 0,
        unselectedLabelColor: COLOR.white.withValues(alpha: 0.5),
        labelPadding: EdgeInsets.zero, // 移除默认的额外边距
      ),
    );
  }

  Widget _buildBodyView(int tabIndex) {
    return EasyRefresh(
      controller: controller.refreshController,
      refreshOnStart: true,
      onRefresh: () async {
        controller.getHttpData(isRefresh: true, tabIndex: tabIndex);
      },
      onLoad: () async {
        controller.getHttpData(isRefresh: false, tabIndex: tabIndex);
      },
      child:
      tabIndex == 2 ? _buildListView(tabIndex) : _buildGridView(tabIndex),
    );
  }

  _buildListView(int tabIndex) {
    return PagedListView.separated(
      pagingController: controller.pagingControllers[tabIndex]!,
      padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 10.w),
      builderDelegate: PagedChildBuilderDelegate<dynamic>(
        firstPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
        newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
        noMoreItemsIndicatorBuilder: (context) => const NoMore(),
        noItemsFoundIndicatorBuilder: (context) => const NoData(),
        itemBuilder: (context, value, index) => CommunityCell(model: value),
      ),
      separatorBuilder: (context, index) => 10.verticalSpace,
    );
  }

  _buildGridView(int tabIndex) {
    print("tabIndex>>>"+tabIndex.toString());
    int crossAxisCount;
    double childAspectRatio = VideoBaseCell.smallAsp();
    if (tabIndex == 0) {
      crossAxisCount = 2;
      childAspectRatio = 163 / 150;
    }
    else if (tabIndex == 2) {
      crossAxisCount = 1;
    } else if (tabIndex == 3 || tabIndex == 4) {
      crossAxisCount = 3;
      childAspectRatio = 0.5;
    } else {
      crossAxisCount = 2;
      childAspectRatio = 0.63;
    }
    return PagedGridView(
      pagingController: controller.pagingControllers[tabIndex]!,
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.w),
      builderDelegate: PagedChildBuilderDelegate<dynamic>(
        firstPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
        newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
        noMoreItemsIndicatorBuilder: (context) => const NoMore(),
        noItemsFoundIndicatorBuilder: (context) => const NoData(),
        itemBuilder: (context, value, index) {
          if (tabIndex == 0) {
            //长视频
            return VideoBaseCell.small(video: value);
          }
          if (tabIndex == 1) {
            //短视频
            return VideoBaseCell.big(video: value);
          }
          if (tabIndex == 2) {
            //帖子
            return CommunityCell(
              model: value,
            );
          }
          if (tabIndex == 3) {
            //漫画
            return ComicsCell(
              comicsTitle: value.comicsTitle ?? "",
              coverImg: value.coverImg ?? "",
              comicsId: value.comicsId ?? 0,
            );
          }
          if (tabIndex == 4) {
            //小说
            return NovelItemView(
              fictionId: value.fictionId ?? 0,
              novelName: value.fictionTitle ?? "小说名字",
              coverImage: value.coverImg ?? '',
            );
          }
          return const SizedBox.shrink();
        },
      ),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        mainAxisSpacing: 5.w,
        crossAxisSpacing: 5.w,
        childAspectRatio: childAspectRatio,
      ),
    );
  }
}
