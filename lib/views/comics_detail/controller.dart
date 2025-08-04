import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:soul_app/components/comics_chapter_list_bottom_sheet/comics_chapter_list_bottom_sheet.dart';
import 'package:soul_app/components/common_permission_alert.dart';
import 'package:soul_app/components/diolog/loading/loading_view.dart';
import 'package:soul_app/http/service/api_service.dart';
import 'package:soul_app/model/comics/comics_cell_model/comics_cell_model.dart';
import 'package:soul_app/model/comics/comics_chapter_model/comics_chapter_model.dart';
import 'package:soul_app/model/comics/comics_detail_model/chapter_list.dart';
import 'package:soul_app/model/comics/comics_detail_model/comics_detail_model.dart';
import 'package:soul_app/routes/routes.dart';

// controller.comicsDetail.value =
//                           controller.comicsDetail.value.copyWith(
//                               chapterList: controller
//                                   .comicsDetail.value.chapterList!.reversed
//                                   .toList());

// controller.comicsDetail.value =
//                           controller.comicsDetail.value.copyWith(
//                               chapterList: controller
//                                   .comicsDetail.value.chapterList!.reversed
//                                   .toList());
class ComicsDetailController extends GetxController {
  ComicsDetailController({required this.comicsId});

  final int comicsId;

  final Rx<ComicsDetailModel> comicsDetail =
      Rx<ComicsDetailModel>(ComicsDetailModel());

  final RxList<ComicsCellModel> recComics = RxList<ComicsCellModel>([]);

  final RxBool chapterListIsReverse = RxBool(false);

  List<ChapterList> get reverseChapterList =>
      comicsDetail.value.chapterList?.reversed.toList() ?? [];

  ValueNotifier<List<ComicsChapterModel>> chapterList = ValueNotifier([]);

  ScrollController scrollController = ScrollController();
  ScrollController scrollController1 = ScrollController();

  ValueNotifier<bool> showTitle = ValueNotifier(false);
  ValueNotifier<bool> sort = ValueNotifier(true);
  ValueNotifier<bool> offset = ValueNotifier(true);

  final RxDouble height = RxDouble(0);

  void updateChapterListIsReverse() {
    chapterListIsReverse.value = !chapterListIsReverse.value;
  }

  void onScroll() {
    if (scrollController1.offset >= 300.w) {
      showTitle.value = true;
    } else {
      showTitle.value = false;
    }
  }

  void jumpToChapter(int index) {
    // Navigator.pop(context);

    // Navigator.push(
    //     context,
    //     MaterialPageRoute(
    //         builder: (context) => Obx(() => ComicsChapter(
    //             chapterId: value[index].chapterId!,
    //             chapters: controller.comicsDetail.value.chapterList!,
    //             comicsInfo: controller.comicsDetail.value,
    //             callBack: controller.updateIsInBook))));
  }

  void _initComicsDetail() async {
    final response = await httpInstance.get<ComicsDetailModel>(
        url: "comics/base/info",
        queryMap: {
          "comicsId": comicsId,
        },
        complete: ComicsDetailModel.fromJson);
    comicsDetail.value = response ?? ComicsDetailModel();
    height.value = (comicsDetail.value.chapterList?.length ?? 0) * 72.w;
  }

  Future bookSubmit() async {
    // comics/book/submit
    final result = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          try {
            await httpInstance.post(url: 'comics/like/submit', body: {
              'comicsId': comicsId,
              'isLike': !comicsDetail.value.isLike!
            });
            return true;
          } catch (_) {
            return false;
          }
        });
    if (result) {
      comicsDetail.value =
          comicsDetail.value.copyWith(isLike: !comicsDetail.value.isLike!);
    }
  }

  void vipTip() {
    permission_alert(Get.context!, desc: "您还不是会员,会员才可以观看", oktitle: "立即开通",
        okAction: () {
      Get.toNamed(Routes.vip);
    });
  }

  Future<void> _initRecComics() async {
    final recResp = await httpInstance.get<ComicsCellModel>(
        url: 'comics/base/getRec',
        queryMap: {'comicsId': comicsId},
        complete: ComicsCellModel.fromJson);
    recComics.value = recResp ?? [];
  }

  void showComicsChapterListBottomSheet(int lastReadChapterId) {
    showModalBottomSheet(
        context: Get.context!,
        isScrollControlled: true,
        constraints: BoxConstraints(maxHeight: 800.w),
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
        builder: (BuildContext context) {
          Future<void> onClose() async {
            debugPrint('ComicsDetailController showModalBottomSheet onClose');
            Navigator.pop(context);
            await Future.delayed(const Duration(milliseconds: 40));
            // Get.back(); // 使用 Get.back() 关闭
          }

          return ComicsChapterListBottomSheetWidget(
            comicsId: comicsId,
            isEnd: comicsDetail.value.isEnd ?? false,
            chapterNewNum: comicsDetail.value.chapterNewNum ?? 0,
            chapterList: comicsDetail.value.chapterList ?? [],
            lastReadChapterId: lastReadChapterId,
            onClose: onClose,
          );
        });
  }

  void startRead() {
    if (comicsDetail.value.chapterList?.isEmpty ?? true) {
      return;
    }

    var chapterId = comicsDetail.value.lastReadChapterId ??
        comicsDetail.value.chapterList?.first.chapterId;

    if (chapterId == null) {
      return;
    }

    Get.toComicsChapterDetailByChapterId(
        comicsId: comicsId, chapterId: chapterId);
  }

  @override
  void onInit() {
    super.onInit();
    _initComicsDetail();
    _initRecComics();
    scrollController1.addListener(() {
      onScroll();
    });
  }

  @override
  void onClose() {
    scrollController.dispose();
    scrollController1.dispose();
    super.onClose();
  }
}
