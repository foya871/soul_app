import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:soul_app/components/ad/ad.dart';

import '../../../http/api/api.dart';
import '../../../model/play/cdn_model.dart';
import '../../../model/video_base_model.dart';
import '../../../services/app_service.dart';
import '../../../services/storage_service.dart';
import '../../../utils/consts.dart';
import '../../../utils/enum.dart';
import '../../../utils/logger.dart';
import '../../../utils/m3u8_download/m3u8_pre_cache.dart';
import '../../../utils/utils.dart';
import 'common/short_v_p_cell_controller.dart';
import 'common/short_video_model.dart';
import 'common/toggleable_scroll_paged_page_view.dart';

enum ShortVideoPlayerMode {
  local,
  remote,
}

const _pageSize = 30;
const _invisibleItemsThreshold = 5; // 提前加载下一页的数量
const _preLoadDetailCount = 2; // 详情预加载数量

typedef ShortVideoOrAdModel = dynamic; // videoId | AdInfoModel
const adPlace = AdApiType.INSERT_IMAGE;

class ShortVideoPlayerPageController extends GetxController {
  late final ShortVideoPlayerMode mode;

  ShortVideoPlayerPageController();
  late final int _adInterval;
  int _lastSliceCount = 0;
  bool _inited = false;

  AdInfoModel? getNextAd() => adHelper.getAdInfo(adPlace);

  final pagingController =
      ToggleableScrollPagingController<int, ShortVideoOrAdModel>(
    firstPageKey: Consts.pageFirst,
    invisibleItemsThreshold: _invisibleItemsThreshold,
  );
  late final PageController pageController;
  var cdnLines = <CdnRsp>[];
  double volume = 100.0;
  int currentIndex = -1;
  bool pageVisible = false;
  final cellControllers = <int, ShortVPCellController>{};
  final adCountdownFinishedIndexes = <int>{};

  StorageService get storageService => Get.find<StorageService>();

  void onPlayerCompleted() {
    if (isClosed) return;
  }

  void preLoadDetail(int index) {
    final itemList = pagingController.itemList;
    if (itemList == null || itemList.isEmpty) return;
    if (index < 0) return;
    final length = itemList.length;
    int preCount = 0;
    while (index < length) {
      final item = itemList[++index];
      if (item is ShortVideoModel) {
        item.fetchDetail(preCache: true);
        preCount++;
        if (preCount >= _preLoadDetailCount) {
          break;
        }
      }
    }
  }

  void onVisibleChange(bool pageVisible) {
    this.pageVisible = pageVisible;
    // 这里分为两种情况,
    // 1. 当本页面还在加载中就切走了，cell还未创建
    // 2. 当cell 已经加载完成了再切走
    // 所以 这里不直接使用 findCellController
    cellControllers[currentIndex]?.onPageVisibleChange(pageVisible);
  }

  void onAdCountDownFinish(int index) {
    adCountdownFinishedIndexes.add(index);
    pagingController.enableScroll();
  }

  bool adNeedCountDown(int index) =>
      !adCountdownFinishedIndexes.contains(index);

  void onPageIndexChanged(int index) {
    logger.d('onPageIndexChanged $index');
    deleteCellController(currentIndex);
    currentIndex = index;
    preLoadDetail(currentIndex);
    if (index < (pagingController.itemList?.length ?? 0)) {
      final item = pagingController.itemList?[index];
      if (item is AdInfoModel) {
        if (adNeedCountDown(index)) {
          pagingController.disableScroll();
        }
      }
    }

    cellControllers[currentIndex]?.onPageIndexChange(currentIndex);
  }

  ShortVPCellController findCellController(int index, ShortVideoModel model) {
    return cellControllers.putIfAbsent(
      index,
      () => Get.find<ShortVPCellController>()
        ..init(
          model,
          pageController: this,
        ),
    );
  }

  void deleteCellController(int index) {
    final c = cellControllers[index];
    if (c == null) return;
    Get.asap(() {
      c.onDelete();
      Get.log('"ShortVPCellController index:$index" onClose() called');
      Get.log('"ShortVPCellController index:$index" deleted from memory');
      cellControllers.remove(index);
    });
  }

  void _initAdInterval() {
    _adInterval = adHelper.getInsertWeight(adPlace);
  }

  List<ShortVideoOrAdModel> _insertAd(List<VideoBaseModel> videos,
      {required int startIndex}) {
    final items = <ShortVideoOrAdModel>[];
    for (final e in videos) {
      items.add(ShortVideoModel(e, index: startIndex++));
      if (_adInterval > 0) {
        _lastSliceCount++;
        if (_lastSliceCount == _adInterval) {
          final ad = getNextAd();
          if (ad != null) {
            startIndex++;
            items.add(ad);
          }
          _lastSliceCount = 0;
        }
      }
    }
    return items;
  }

  void _fetchLocalVideos(int page,
      {required List<ShortVideoOrAdModel> models}) {
    pagingController.appendLastPage(models);

    if (page == Consts.pageFirst && models.isNotEmpty) {
      onPageIndexChanged(0);
    }
  }

  Future<void> _fetchRemoteVideos(int page) async {
    List<VideoBaseModel>? resp;

    final classify = Get.find<AppService>()
        .shiPinTabs
        .firstWhereOrNull((e) => e.type == ShiPinClassifyTypeEnum.short);
    if (classify != null) {
      resp = await Api.fetchVideosByClassify(
        classifyId: classify.classifyId,
        page: page,
        pageSize: _pageSize,
        sortType: VideoSortTypeEnum.latest,
      );
    }
    if (resp == null) {
      pagingController.error = 'error';
      return;
    }

    List<ShortVideoOrAdModel> items =
        _insertAd(resp, startIndex: pagingController.itemList?.length ?? 0);

    if (resp.length < _pageSize) {
      pagingController.appendLastPage(items);
    } else {
      pagingController.appendPage(items, page + 1);
    }
    if (page == Consts.pageFirst) {
      adCountdownFinishedIndexes.clear();
      onPageIndexChanged(0);
    }
  }

  void _initInner() {
    _initAdInterval();

    pagingController.addStatusListener((status) {
      if (status == PagingStatus.loadingFirstPage) {
        currentIndex = -1;
        _deleteAllCellController();
      }
    });

    if (mode == ShortVideoPlayerMode.local) {
      final localVideos =
          Utils.asType<List<VideoBaseModel>>(Get.arguments?['videos'])!;
      final localVideoInitId = Utils.asType<int>(Get.arguments?['initId']);

      final models = _insertAd(localVideos, startIndex: 0);
      if (localVideos.isEmpty) {
        pageController = PageController();
      } else {
        var initIndex = models.indexWhere(
          (e) => e is ShortVideoModel && e.base.videoId == localVideoInitId,
        );
        if (initIndex < 0) initIndex = 0;
        pageController = PageController(initialPage: initIndex);
      }

      pagingController.addPageRequestListener(
        (page) => _fetchLocalVideos(page, models: models),
      );
    } else {
      pageController = PageController();
      pagingController.addPageRequestListener(_fetchRemoteVideos);
    }
  }

  Future<void> getAllLines() async {
    final rsp = await Api.fetchCdnLines();
    if (rsp != null) {
      cdnLines.assignAll(rsp);
    }
  }

  void init(ShortVideoPlayerMode mode) {
    if (_inited) return;
    _inited = true;
    this.mode = mode;

    _initInner();
  }

  @override
  void onInit() {
    getAllLines();
    // GetWidget 延迟初始
    M3u8PreCache.clearAll();
    super.onInit();
  }

  void _deleteAllCellController() {
    cellControllers.forEach((k, _) => deleteCellController(k));
  }

  @override
  void onClose() {
    _deleteAllCellController();
    pageController.dispose();
    pagingController.dispose();

    super.onClose();
  }
}
