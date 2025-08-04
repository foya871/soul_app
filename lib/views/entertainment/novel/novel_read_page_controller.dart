import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:soul_app/components/diolog/loading/loading_view.dart';
import 'package:soul_app/utils/logger.dart';

import '../../../http/api/api.dart';
import '../../../model/novel/novel_chapters_details_model.dart';
import '../../../model/novel/novel_details_model.dart';
import '../../../model/novel/novel_model.dart';

class NovelReadPageController extends GetxController {
  var fictionId = 0;
  final ScrollController scrollController = ScrollController();

  // 控制是否显示返回顶部按钮
  var showBackToTop = false.obs;
  Rx<NovelDetailsModel> novelDetail = NovelDetailsModel().obs;
  var isFavorite = false.obs; // 是否收藏
  RxList<Chapters> chapters = <Chapters>[].obs;
  Rx<NovelChaptersDetailsModel> chaptersDetail =
      NovelChaptersDetailsModel().obs;
  var currentChapterIndex = 0.obs;
  RxList<String> novelContents = <String>[].obs;
  RxList<NovelModel> recommends = <NovelModel>[].obs;

  @override
  void onInit() {
    fictionId = Get.arguments ?? 0;
    super.onInit();
  }

  @override
  void onReady() {
    scrollController.addListener(() {
      if (scrollController.offset > 300) {
        showBackToTop.value = true;
      } else {
        showBackToTop.value = false;
      }
    });
    super.onReady();
    initData();
  }

  initData() {
    LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          await getNovelDetails();
        });
  }

  /// 小说详情
  getNovelDetails() async {
    final response = await Api.getNovelDetails(fictionId: fictionId);
    if (response != null) {
      novelDetail.value = response;
      isFavorite.value = response.isLike ?? false;
      chapters.value = novelDetail.value.chapters ?? [];
      await getNovelChapterDetails(isShowLoading: false);
      getNovelRecommendations();
    }
  }

  /// 小说章节详情
  getNovelChapterDetails({required bool isShowLoading}) async {
    if (isShowLoading) {
      LoadingView.singleton.wrap(
          context: Get.context!,
          asyncFunction: () async {
            await _fetchChapterDetails();
          });
    } else {
      await _fetchChapterDetails();
    }
  }

  _fetchChapterDetails() async {
    final chapter = chapters[currentChapterIndex.value];
    final response = await Api.getNovelChapterDetails(
      fictionId: fictionId,
      chapterId: chapter.chapterId ?? -1,
      chapterNum: chapter.chapterNum ?? -1,
    );
    if (response != null) {
      chaptersDetail.value = response;
      getNoveContent("${chaptersDetail.value.playPath}");
    }
  }

  /// 根据小说章节获取小说内容
  getNoveContent(String fictionUrl) async {
    try {
      final response = await Dio()
          .get(fictionUrl, options: Options(responseType: ResponseType.bytes));
      if (response.statusCode == 200) {
        const firstLength = 100;
        const String kea = 'a';
        final key = utf8.encode(kea);
        Uint8List novelContent = response.data;
        for (int i = 0; i < firstLength; i++) {
          novelContent[i] ^= key[i % key.length];
        }
        String str = const Utf8Decoder().convert(novelContent);
        novelContents.value = _splitText(str, 200);
      }
    } catch (e) {
      logger.e("Error fetching novel content: $e");
    }
  }

  List<String> _splitText(String text, int chunkSize) {
    List<String> chunks = [];

    // 如果文本包含换行符，则按换行符分割
    if (text.contains('\n')) {
      chunks = text.split('\n');
    } else {
      // 否则，按指定字数分割
      for (int i = 0; i < text.length; i += chunkSize) {
        int end = (i + chunkSize < text.length) ? i + chunkSize : text.length;
        chunks.add(text.substring(i, end));
      }
    }

    // 重新计算每个段落，确保它们不超过指定字数
    List<String> finalChunks = [];
    for (String chunk in chunks) {
      if (chunk.length > chunkSize) {
        // 如果分割后的段落超过指定字数，再次按字数分割
        for (int i = 0; i < chunk.length; i += chunkSize) {
          int end =
              (i + chunkSize < chunk.length) ? i + chunkSize : chunk.length;
          finalChunks.add(chunk.substring(i, end));
        }
      } else {
        finalChunks.add(chunk);
      }
    }

    return finalChunks;
  }

  getNovelRecommendations() {
    Api.getNovelRecommendations(fictionId: fictionId).then((response) {
      recommends.value = response;
    });
  }

  /// 收藏/取消收藏 小说
  novelFavoriteOrCancel() async {
    LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          final response = await Api.novelFavoriteOrCancel(
              fictionId: [fictionId], isLike: !isFavorite.value);
          if (response) {
            isFavorite.value = !isFavorite.value; // 切换收藏状态
          }
        });
  }

  ///回到顶部
  void scrollToTop() {
    if (scrollController.hasClients) {
      scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }
}
