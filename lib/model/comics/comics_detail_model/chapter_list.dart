import 'package:json2dart_safe/json2dart.dart';

class ChapterList {
  int? chapterId;
  int? chapterNum;
  String? chapterTitle;
  int? comicsId;
  String? coverImg;
  DateTime? createdAt;
  int? fakeWatchTimes;
  int? price;
  int? watchCondition;

  ChapterList({
    this.chapterId,
    this.chapterNum,
    this.chapterTitle,
    this.comicsId,
    this.coverImg,
    this.createdAt,
    this.fakeWatchTimes,
    this.price,
    this.watchCondition,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('chapterId', this.chapterId)
      ..put('chapterNum', this.chapterNum)
      ..put('chapterTitle', this.chapterTitle)
      ..put('comicsId', this.comicsId)
      ..put('coverImg', this.coverImg)
      ..put('createdAt', this.createdAt)
      ..put('fakeWatchTimes', this.fakeWatchTimes)
      ..put('price', this.price)
      ..put('watchCondition', this.watchCondition);
  }

  ChapterList.fromJson(Map<String, dynamic> json) {
    this.chapterId = json.asInt('chapterId');
    this.chapterNum = json.asInt('chapterNum');
    this.chapterTitle = json.asString('chapterTitle');
    this.comicsId = json.asInt('comicsId');
    this.coverImg = json.asString('coverImg');
    this.createdAt = json.asString('createdAt') != null
        ? DateTime.tryParse(json.asString('createdAt')!)
        : null;
    this.fakeWatchTimes = json.asInt('fakeWatchTimes');
    this.price = json.asInt('price');
    this.watchCondition = json.asInt('watchCondition');
  }

  static ChapterList toBean(Map<String, dynamic> json) =>
      ChapterList.fromJson(json);
}
