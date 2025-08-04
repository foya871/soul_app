import 'package:json2dart_safe/json2dart.dart';

class ComicsChapterDetailModel {
  bool? canWatch;
  int? chapterId;
  int? chapterNum;
  String? chapterTitle;
  int? comicsId;
  String? coverImg;
  DateTime? createdAt;
  String? domain;
  List<String>? imgList;
  String? info;
  int? price;
  int? reasonType;
  DateTime? updatedAt;
  int? userId;
  int? watchCondition;

  ComicsChapterDetailModel({
    this.canWatch,
    this.chapterId,
    this.chapterNum,
    this.chapterTitle,
    this.comicsId,
    this.coverImg,
    this.createdAt,
    this.domain,
    this.imgList,
    this.info,
    this.price,
    this.reasonType,
    this.updatedAt,
    this.userId,
    this.watchCondition,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('canWatch', this.canWatch)
      ..put('chapterId', this.chapterId)
      ..put('chapterNum', this.chapterNum)
      ..put('chapterTitle', this.chapterTitle)
      ..put('comicsId', this.comicsId)
      ..put('coverImg', this.coverImg)
      ..put('createdAt', this.createdAt)
      ..put('domain', this.domain)
      ..put('imgList', this.imgList)
      ..put('info', this.info)
      ..put('price', this.price)
      ..put('reasonType', this.reasonType)
      ..put('updatedAt', this.updatedAt)
      ..put('userId', this.userId)
      ..put('watchCondition', this.watchCondition);
  }

  ComicsChapterDetailModel.fromJson(Map<String, dynamic> json) {
    this.canWatch = json.asBool('canWatch');
    this.chapterId = json.asInt('chapterId');
    this.chapterNum = json.asInt('chapterNum');
    this.chapterTitle = json.asString('chapterTitle');
    this.comicsId = json.asInt('comicsId');
    this.coverImg = json.asString('coverImg');
    this.createdAt = json.asString('createdAt') != null
        ? DateTime.tryParse(json.asString('createdAt')!)
        : null;
    this.domain = json.asString('domain');
    this.imgList = json.asList<String>('imgList');
    this.info = json.asString('info');
    this.price = json.asInt('price');
    this.reasonType = json.asInt('reasonType');
    this.updatedAt = json.asString('updatedAt') != null
        ? DateTime.tryParse(json.asString('updatedAt')!)
        : null;
    this.userId = json.asInt('userId');
    this.watchCondition = json.asInt('watchCondition');
  }

  static ComicsChapterDetailModel toBean(Map<String, dynamic> json) =>
      ComicsChapterDetailModel.fromJson(json);
}
