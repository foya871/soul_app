import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:soul_app/components/common_permission_alert.dart';
import 'package:soul_app/components/easy_toast.dart';
import 'package:soul_app/http/service/api_code.dart';
import 'package:soul_app/http/service/api_error_code_wrap.dart';
import 'package:soul_app/http/service/api_service.dart';
import 'package:soul_app/model/comics/comics_chapter_detail_model/comics_chapter_detail_model.dart';
import 'package:soul_app/routes/routes.dart';
import 'package:soul_app/services/user_service.dart';
import 'package:soul_app/utils/utils.dart';
import 'package:soul_app/views/comics_detail/controller.dart';

class ComicsChapterDetailController extends GetxController {
  final int chapterId;
  final int comicsId;

  ComicsChapterDetailController(
      {required this.chapterId, required this.comicsId})
      : comicsDetailControllerTag =
            Utils.generateUniqueString(comicsId.toString());

  final String comicsDetailControllerTag;

  final Rx<ComicsChapterDetailModel> chapterDetail =
      Rx<ComicsChapterDetailModel>(ComicsChapterDetailModel());

  Future<void> buyChapter() async {
    try {
      await httpInstance.post(url: 'comics/base/tran/pur/comics', body: {
        'chapterId': chapterId,
      });
      getChapterDetail();
      Get.find<UserService>().updateAPIAssetsInfo();
    } catch (e) {
      final code = ApiErrorWrap.wrap(e).code ?? 0;
      if (code == ApiCode.goldLack) {
        permission_alert(Get.context!, desc: "余额不足,请前往充值", oktitle: "去充值",
            okAction: () {
          // Get.toNamed(Routes.recharge);
          // Get.toWallet();
          Get.toVip(tabInitIndex: 1);
        });
      }
    }
  }

  Future<void> getChapterDetail() async {
    try {
      ComicsChapterDetailModel? response =
          await httpInstance.get<ComicsChapterDetailModel>(
              url: "comics/base/chapterInfo",
              queryMap: {
                "chapterId": chapterId,
              },
              complete: ComicsChapterDetailModel.fromJson);

      if (response != null) {
        chapterDetail.value = response;
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  void go2BeforeChapter() {
    final chapterList =
        Get.find<ComicsDetailController>(tag: comicsDetailControllerTag)
            .comicsDetail
            .value
            .chapterList;
    if (chapterList == null || chapterList.isEmpty) {
      return;
    }

    final currentChapterIndex =
        chapterList.indexWhere((element) => element.chapterId == chapterId);
    if (currentChapterIndex == -1) {
      return;
    }
    if (currentChapterIndex == 0) {
      EasyToast.show('当前为第一话');
      return;
    }
    final beforeChapterId = chapterList[currentChapterIndex - 1].chapterId;
    if (beforeChapterId == null) {
      return;
    }
    debugPrint("beforeChapterId: $beforeChapterId");
    Get.toComicsChapterDetailByChapterId(
        comicsId: comicsId, chapterId: beforeChapterId);
  }

  void go2NextChapter() {
    final chapterList =
        Get.find<ComicsDetailController>(tag: comicsDetailControllerTag)
            .comicsDetail
            .value
            .chapterList;
    if (chapterList == null || chapterList.isEmpty) {
      return;
    }
    final currentChapterIndex =
        chapterList.indexWhere((element) => element.chapterId == chapterId);
    if (currentChapterIndex == -1) {
      return;
    }
    if (currentChapterIndex == chapterList.length - 1) {
      EasyToast.show('当前为最后一话');
      return;
    }
    final nextChapterId = chapterList[currentChapterIndex + 1].chapterId;
    if (nextChapterId == null) {
      return;
    }
    Get.toComicsChapterDetailByChapterId(
        comicsId: comicsId, chapterId: nextChapterId);
  }

  void showChapterList() {
    Get.find<ComicsDetailController>(tag: comicsDetailControllerTag)
        .showComicsChapterListBottomSheet(chapterId);
  }

  @override
  void onInit() {
    super.onInit();
    getChapterDetail();
  }
}
