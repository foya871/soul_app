import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:soul_app/components/ad/ad.dart';
import 'package:soul_app/model/novel/novel_classify_model.dart';

import '../../../http/api/api.dart';
import '../../../utils/enum.dart';

class NovelPageController extends GetxController {
  final ScrollController scrollController = ScrollController();
  EasyRefreshController refreshController = EasyRefreshController();

  final PagingController<int, dynamic> pagingControllers =
      PagingController(firstPageKey: 1);
  RxList<String> sorts = ['最新', '最热', '最多收藏'].obs;
  RxList<NovelClassifyModel> classifys = <NovelClassifyModel>[].obs;

  var sortsSelectedIndex = 0.obs; //  排序
  var classifySelectedIndex = (-1).obs; // 分类
  //需要传给后台的值
  int currentSortingId = 1;
  int currentClassifyId = -1;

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

    ///广告
    interval = adHelper.getInsertWeight(AdApiType.THREE_COLUMN_WATERFALL_VERTICAL);
  }

  @override
  void onReady() {
    super.onReady();
    getClassify();
  }

  ///获取分类
  Future<void> getClassify() async {
    final response = await Api.getNovelClassify();
    if (response.isNotEmpty) {
      classifys.assignAll(response); // Use assignAll for better performance
    }
  }

  getHttpData({required bool isRefresh}) async {
    if (isRefresh) {
      pageIndex = 1;
      pagingControllers.refresh();
    }
    Api.getNovelList(
            page: pageIndex,
            orderType: currentSortingId,
            classId: currentClassifyId)
        .then((response) {
      if (response.isNotEmpty) {
        List<dynamic> list = [];
        for (int i = 0; i < response.length; i++) {
          // 添加小说
          list.add(response[i]);
          if (interval != 0 && (i + 1) % interval == 0) {
            // 添加广告
            list.add("AD");
          }
        }
        pagingControllers.appendPage(list, pageIndex);
        pageIndex++;
      } else {
        pagingControllers.appendLastPage(response);
      }
    });
  }
}
