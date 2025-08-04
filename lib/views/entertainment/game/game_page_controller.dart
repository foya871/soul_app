import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:soul_app/components/ad/ad.dart';
import 'package:soul_app/components/diolog/loading/loading_view.dart';
import 'package:soul_app/model/game/game_classify_model.dart';
import 'package:soul_app/model/game/game_model.dart';

import '../../../http/api/api.dart';
import '../../../utils/enum.dart';

class GamePageController extends GetxController {
  final ScrollController scrollController = ScrollController();
  EasyRefreshController refreshController = EasyRefreshController();
  RxList<GameClassifyModel> gameClassify = <GameClassifyModel>[].obs;
  List<(String, int)> type = [('全部', 0), ('安卓', 1), ('PC', 2), ('IOS', 3)];
  var currentClassifyIndex = 0.obs; // 当前选择的分类
  var currentTypeIndex = 0.obs; // 当前选择的类型

  final PagingController<int, GameModel> pagingControllers =
      PagingController(firstPageKey: 1);
  int pageIndex = 1;

  // 控制是否显示返回顶部按钮
  var showBackToTop = false.obs;

  int interval = 0;

  @override
  void onInit() {
    scrollController.addListener(() {
      if (scrollController.offset > 300) {
        showBackToTop.value = true;
      } else {
        showBackToTop.value = false;
      }
    });
    super.onInit();
    interval = adHelper.getInsertWeight(AdApiType.ONE_COLUMN_WATERFALL_VERTICAL);
  }

  @override
  void onReady() {
    super.onReady();
    getClassify();
  }

  ///获取分类
  Future<void> getClassify() async {
    final response = await Api.getGameClassify();
    if (response.isNotEmpty) {
      gameClassify.assignAll(response);
      getHttpData(isRefresh: true);
    }
  }

  ///获取游戏列表数据
  getHttpData({required bool isRefresh}) async {
    LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          if (isRefresh) {
            pageIndex = 1;
            pagingControllers.refresh();
          }
          final classifyId =
              gameClassify[currentClassifyIndex.value].gameCollectionId ?? 0;
          final typeId = type[currentTypeIndex.value].$2;
          final response = await Api.getGameList(
              page: pageIndex, gameCollectionId: classifyId, hostType: typeId);
          if (response.isNotEmpty) {
            pagingControllers.appendPage(response, pageIndex);
            pageIndex++;
          } else {
            pagingControllers.appendLastPage(response);
          }
        });
  }

  String getHotType(List<int> list) {
    if (list.isEmpty) return '';

    final selectedTypes =
        type.where((t) => list.contains(t.$2)).map((t) => t.$1).join('/');

    return selectedTypes;
  }
}
