import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:soul_app/http/service/api_service.dart';
import 'package:soul_app/model/comics/comics_classify_cell_model/comics_classify_cell_model.dart';

class ComicsHomeModuleController extends GetxController {
  final ScrollController scrollController = ScrollController();

  // 控制是否显示返回顶部按钮
  final RxBool showBackToTop = false.obs;

  final RxList<ComicsClassifyCellModel> comicsClassifyList =
      <ComicsClassifyCellModel>[].obs;

  final RxString currentTitle = "".obs;

  updateCurrentTitle(String title) {
    currentTitle.value = title;
  }

  Future<void> _getComicsClassifyList() async {
    try {
      List<ComicsClassifyCellModel>? response = await httpInstance.get(
          url: "comics/other/classList",
          complete: ComicsClassifyCellModel.fromJson);
      if (response != null && response.isNotEmpty) {
        comicsClassifyList.addAll(response);
        updateCurrentTitle(comicsClassifyList.first.title ?? '');
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  @override
  void onInit() {
    _getComicsClassifyList();

    scrollController.addListener(() {
      showBackToTop.value = scrollController.offset > 200;
    });
    super.onInit();
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }
}
