part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiVideo on _Api {
  // 获取标签
  Future<List<TagsModel>?> fetchVideoHotTagsByClassify(int classifyId) =>
      fetchVideoTagsByClassify(classifyId: classifyId, mark: 2);

  Future<List<TagsModel>?> fetchVideoTagsByClassify(
      {required int classifyId, int? mark}) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/tags/getTags',
        queryMap: {'classifyId': classifyId, 'mark': mark},
        complete: TagsModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<ClassifyItem>> fetchClassifyList(int classifyId) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/top/classifyList',
        queryMap: {'id': classifyId},
        complete: ClassifyItem.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  // 榜单视频
  Future<List<VideoBaseModel>?> fetchVideoRankByClassify({
    required int classifyId,
    required int page,
    required int pageSize,
    required int type,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/getRankVideos',
        queryMap: {
          'classifyId': classifyId,
          'page': page,
          'pageSize': pageSize,
          'type': type,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // 查询网黄
  Future<PornographyListResp?> fetchPornography({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'content/getPornographyList',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: PornographyListResp.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  // 短视频-关注
  Future<List<VideoBaseModel>?> fetchShortVideoFocusList({
    required int page,
    required int pageSize,
  }) =>
      _fetchShortVideo(
        page: page,
        pageSize: pageSize,
        recommend: false,
      );

  // 短视频-推荐
  Future<List<VideoBaseModel>?> fetchShortVideoRecommend({
    required int page,
    required int pageSize,
    bool? refresh,
  }) =>
      _fetchShortVideo(
          page: page, pageSize: pageSize, recommend: true, refresh: refresh);

  // 短视频
  Future<List<VideoBaseModel>?> _fetchShortVideo({
    required int page,
    required int pageSize,
    bool? recommend,
    bool? refresh,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/queryBrushVideos',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          //排序：1-关注 2-推荐
          'sortType': recommend == true ? 2 : 1,
          "refresh": refresh,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<VideoBaseModel>?> fetchVideoHouse({
    required int page,
    required int pageSize,
    int? sortMark,
    int? videoType,
    String? tagsTitle,
  }) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: 'video/queryVideoHouse',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'sortMark': sortMark,
          'videoType': videoType,
          'tagsTitle': tagsTitle,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///筛选条件查询视频
  Future<List<VideoBaseModel>?> fetchVideoByCondition({
    required int page,
    required int pageSize,
    required int classifyId,
    int? sortType,
    List<int>? tagsId,
  }) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: 'video/getByClassify',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'classifyId': classifyId,
          'sortType': sortType,
          'tagsId': tagsId,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<AttentionUserVideosResp?> fetchAttentionUserVideo({
    required int page,
    required int pageSize,
    VideoSortType? sortType,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/attentionUserVideo',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'sortType': sortType,
        },
        complete: AttentionUserVideosResp.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  // 标签列表
  Future<List<TagsModel>?> fetchTagsList({int? parentId}) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/tagsList',
        queryMap: {
          'parentId': parentId,
        },
        complete: TagsModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///添加视频评论
  Future<CommentModel?> addVideoComment({
    required int videoId,
    required String content,
    int? topId,
    int? parentId,
  }) =>
      _addComment(
        content: content,
        url: 'video/saveComment',
        videoId: videoId,
        topId: topId,
        parentId: parentId,
      );

  ///添加动态社区评论
  Future<CommentModel?> addDynamicComment({
    required int dynamicId,
    required String content,
    int? topId,
    int? parentId,
  }) =>
      _addComment(
        content: content,
        url: 'community/dynamic/saveComment',
        dynamicId: dynamicId,
        topId: topId,
        parentId: parentId,
      );

  Future<CommentModel?> _addComment({
    int? videoId,
    int? dynamicId,
    required String content,
    required String url,
    int? topId,
    int? parentId,
  }) async {
    try {
      CommentModel? result = await httpInstance.post(
        url: url,
        body: {
          'videoId': videoId,
          'dynamicId': dynamicId,
          'content': content,
          'topId': topId,
          'parentId': parentId,
        },
        complete: CommentModel.fromJson,
      );
      return result;
    } catch (_) {
      return null;
    }
  }
}
