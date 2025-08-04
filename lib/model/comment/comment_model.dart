/*
 * @Author: wangdazhuang
 * @Date: 2024-08-28 17:59:58
 * @LastEditTime: 2025-06-18 09:12:15
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /soul_app/lib/model/comment/comment_model.dart
 */
import 'package:json2dart_safe/json2dart.dart';
import 'package:soul_app/components/ad/ad.dart';
import '../user/user_info_model.dart';

class CommentModel {
  int beUserId;
  String beUserName;
  int commentId;
  String content;
  String createdAt;
  int fakeLikes;
  String img;
  bool isLike;
  String jumpUrl;
  String logo;
  bool officialComment;
  int parentId;
  int replyNum;
  int type;
  int userId;
  int videoId;
  String nickName;

  List<CommentModel>? replyItems;
  UserInfo? creator;
  AdInfoModel? ad;
  CommentModel.empty() : this.fromJson({});

  CommentModel.fromJson(Map<String, dynamic> json)
      : beUserId = json.asInt('beUserId'),
        beUserName = json.asString('beUserName'),
        commentId = json.asInt('commentId'),
        content = json.asString('content'),
        createdAt = json.asString('createdAt'),
        fakeLikes = json.asInt('fakeLikes'),
        img = json.asString('img'),
        isLike = json.asBool('isLike'),
        jumpUrl = json.asString('jumpUrl'),
        logo = json.asString('logo'),
        officialComment = json.asBool('officialComment'),
        parentId = json.asInt('parentId'),
        replyNum = json.asInt('replyNum'),
        type = json.asInt('type'),
        userId = json.asInt('userId'),
        videoId = json.asInt('videoId'),
        nickName = json.asString('nickName'),
        creator = json.asBean(
            'creator', (v) => UserInfo.fromJson(Map<String, dynamic>.from(v))),
        replyItems = json.asList<CommentModel>(
          'replyItems',
          (v) => CommentModel.fromJson(Map<String, dynamic>.from(v)) ?? [],
        );
  static toBean(Map<String, dynamic> json) => CommentModel.fromJson(json);

  static const _adCommentId = -999;
  bool get isAd => commentId == CommentModel._adCommentId;

  CommentModel.fromAd(AdInfoModel model)
      : ad = model,
        beUserId = 0,
        beUserName = '',
        content = '',
        createdAt = '',
        fakeLikes = 0,
        img = '',
        isLike = false,
        jumpUrl = '',
        logo = '',
        officialComment = false,
        parentId = 0,
        replyNum = 0,
        type = 0,
        userId = 0,
        videoId = 0,
        nickName = '',
        commentId = CommentModel._adCommentId;
}
