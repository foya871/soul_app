part of 'api.dart';

///小说
extension ApiNovel on _Api {
  /// 获取分类
  Future<List<NovelClassifyModel>> getNovelClassify() async {
    try {
      final response = await httpInstance.get(
        url: 'fiction/other/classList',
        complete: NovelClassifyModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  /// 获取TAG
  Future<List<NovelTagModel>> getNovelTags() async {
    try {
      final response = await httpInstance.get(
        url: 'fiction/other/tagList',
        complete: NovelTagModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  /// 获取小说列表
  /// [classId] 分类ID
  Future<List<NovelModel>> getNovelList({
    int classId = -1,
    int fictionSpace = -1,
    int orderType = -1,
    List<int>? tagIds,
    required int page,
    int pageSize = 20,
  }) async {
    try {
      final response = await httpInstance.post(
        url: 'fiction/base/findList',
        body: {
          if (classId != -1) 'classId': classId,
          if (fictionSpace != -1) 'fictionSpace': fictionSpace,
          if (orderType != -1) 'orderType': orderType,
          if (tagIds != null && tagIds.isNotEmpty) 'tagIds': tagIds,
          'page': page,
          'pageSize': pageSize,
        },
        complete: NovelModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  /// 小说详情
  Future<NovelDetailsModel?> getNovelDetails({
    required int fictionId,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'fiction/base/info',
        queryMap: {'fictionId': fictionId},
        complete: NovelDetailsModel.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  /// 小说章节详情
  Future<NovelChaptersDetailsModel?> getNovelChapterDetails({
    required int fictionId,
    int chapterId = -1,
    int chapterNum = -1,
  }) async {
    try {
      Map<String, dynamic> queryMap = {'fictionId': fictionId};
      if (chapterId != -1) {
        queryMap['chapterId'] = chapterId;
      }
      if (chapterNum != -1) {
        queryMap['chapterNum'] = chapterNum;
      }
      logger.d('getNovelChapterDetails queryMap: $queryMap');
      final response = await httpInstance.get(
        url: 'fiction/base/chapterInfo',
        queryMap: queryMap,
        complete: NovelChaptersDetailsModel.fromJson,
      );
      return response;
    } catch (e) {
      logger.e('e: $e');
      return null;
    }
  }

  /// 根据小说获取推荐小说列表
  Future<List<NovelModel>> getNovelRecommendations({
    required int fictionId,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'fiction/base/getRec',
        queryMap: {'fictionId': fictionId},
        complete: NovelModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  /// 收藏/取消收藏 小说
  Future<bool> novelFavoriteOrCancel({
    required List<int> fictionId,
    required bool isLike,
  }) async {
    try {
      await httpInstance.post(
        url: 'fiction/like/submit',
        body: {'fictionIds': fictionId, 'isLike': isLike},
      );
      return true;
    } catch (e) {
      return false;
    }
  }
//
// ///  购买小说
// Future<void> novelBuy({
//   required int chapterId,
//   required int fictionId,
// }) async {
//   try {
//     final response = await httpInstance.post(
//       url: 'fiction/buy/submit',
//       body: {"chapterId": chapterId, "fictionId": fictionId},
//     );
//     return response;
//   } catch (e) {
//     throw e;
//   }
// }
}
