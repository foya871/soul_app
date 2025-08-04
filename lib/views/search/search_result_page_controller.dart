import 'dart:math';

import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../model/video_base_model.dart' show VideoBaseModel;
import '../../../services/storage_service.dart';
import '../../components/diolog/loading/loading_view.dart';
import '../../http/service/api_service.dart';
import '../../model/comics/comics_cell_model/comics_cell_model.dart';
import '../../model/community/community_model.dart';
import '../../model/novel/novel_model.dart';

class SearchResultPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  EasyRefreshController refreshController = EasyRefreshController();
  final service = Get.find<StorageService>();
  String keyWord = "";
  late TabController tabController;

//1-视频，2-抖音，3-合集，4-帖子，5-游戏，6-写真，7-小说

  List<(String, int)> tabs = [
    // ('视频', 1),
    // ('抖音', 2),
    // ('帖子', 3),
    // ('漫画', 4),
    // ('写真', 5),
    // ('小说', 6),
    ('长视频', 0),
    ('短视频', 1),
    ('帖子', 2),
    ('漫画', 3),
    ('小说', 4),
  ];
  final Map<int, PagingController<int, dynamic>> pagingControllers = {
    0: PagingController(firstPageKey: 1),
    1: PagingController(firstPageKey: 1),
    2: PagingController(firstPageKey: 1),
    3: PagingController(firstPageKey: 1),
    4: PagingController(firstPageKey: 1),
  };
  Map<int, int> pageIndex = {
    0: 1,
    1: 1,
    2: 1,
    3: 1,
    4: 1,
  };
  @override
  void onInit() {
    keyWord = Get.arguments['keyWord'];
    tabController = TabController(length: tabs.length, vsync: this)
      ..addListener(() {
        if (tabController.indexIsChanging) return;
      });
    super.onInit();
  }

  List<VideoBaseModel> list1 = [];
  List<VideoBaseModel> list2 = [];
  List<CommunityModel> list3 = [];
  List<ComicsCellModel> list4 = [];
  List<NovelModel> list5 = [];
  getHttpData({required bool isRefresh, required int tabIndex}) async {
    int? videoMark;
    int? type;
    if (tabIndex == 0) {
      type = 1;
      videoMark = 1;
    } else if (tabIndex == 1) {
      videoMark = 2;
      type = 1;
    } else {
      type = tabIndex;
      videoMark = null;
    }
    if (isRefresh) {
      pageIndex[tabIndex] = 1;
      pagingControllers[tabIndex]!.refresh();
    }

    await LoadingView.singleton
        .wrap(
      context: Get.context!,
      asyncFunction: () => httpInstance.get(
        url: '/search/keyWord',
        queryMap: {
          'searchWord': keyWord,
          'videoMark': videoMark,
          'page': pageIndex[tabIndex],
          'type': type,
          'pageSize': 20
        },
      ),
    )
        .then((response) {
      Get.log("===========>返回数据 $response");

      list1 = ((response["videoList"] ?? []) as List)
          .map((e) => VideoBaseModel.fromJson(e))
          .toList();
      list2 = ((response["videoList"] ?? []) as List)
          .map((e) => VideoBaseModel.fromJson(e))
          .toList();
      list3 = ((response["dynamicList"] ?? []) as List)
          .map((e) => CommunityModel.fromJson(e))
          .toList();
      list4 = ((response["comicsList"] ?? []) as List)
          .map((e) => ComicsCellModel.fromJson(e))
          .toList();
      list5 = ((response["factionList"] ?? []) as List)
          .map((e) => NovelModel.fromJson(e))
          .toList();

      if (tabIndex == 0) {
        if (list1.isNotEmpty) {
          pagingControllers[tabIndex]!.appendPage(list1, pageIndex[tabIndex]!);
          pageIndex[tabIndex] = pageIndex[tabIndex]! + 1;
        } else {
          pagingControllers[tabIndex]!.appendLastPage([]);
        }
      }
      if (tabIndex == 1) {
        if (list2.isNotEmpty) {
          pagingControllers[tabIndex]!.appendPage(list2, pageIndex[tabIndex]!);
          pageIndex[tabIndex] = pageIndex[tabIndex]! + 1;
        } else {
          pagingControllers[tabIndex]!.appendLastPage([]);
        }
      }
      if (tabIndex == 2) {
        if (list3.isNotEmpty) {
          pagingControllers[tabIndex]!
              .appendPage(list3 ?? [], pageIndex[tabIndex]!);
          pageIndex[tabIndex] = pageIndex[tabIndex]! + 1;
        } else {
          pagingControllers[tabIndex]!.appendLastPage([]);
        }
      }
      if (tabIndex == 3) {
        if (list4.isNotEmpty) {
          pagingControllers[tabIndex]!
              .appendPage(list4 ?? [], pageIndex[tabIndex]!);
          pageIndex[tabIndex] = pageIndex[tabIndex]! + 1;
        } else {
          pagingControllers[tabIndex]!.appendLastPage([]);
        }
      }
      if (tabIndex == 4) {
        if (list5.isNotEmpty) {
          pagingControllers[tabIndex]!
              .appendPage(list5 ?? [], pageIndex[tabIndex]!);
          pageIndex[tabIndex] = pageIndex[tabIndex]! + 1;
        } else {
          pagingControllers[tabIndex]!.appendLastPage([]);
        }
      }
    });
  }
}
