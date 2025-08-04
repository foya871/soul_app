import 'package:json2dart_safe/json2dart.dart';

import 'chapter_list.dart';
import 'class_list.dart';
import 'station_list.dart';
import 'tag_list.dart';

class ComicsDetailModel {
  String? authorName;
  String? backImg;
  List<ChapterList>? chapterList;
  int? chapterNewNum;
  List<ClassList>? classList;
  int? comicsId;
  String? comicsTitle;
  String? coverImg;
  DateTime? createdAt;
  String? domain;
  int? fakeLikes;
  int? fakeWatchTimes;
  String? info;
  bool? isBooking;
  bool? isEnd;
  bool? isLike;
  int? lastReadChapterId;
  String? logo;
  String? nickName;
  int? price;
  List<StationList>? stationList;
  List<TagList>? tagList;
  DateTime? updatedAt;
  int? userId;
  int? watchCondition;

  ComicsDetailModel({
    this.authorName,
    this.backImg,
    this.chapterList,
    this.chapterNewNum,
    this.classList,
    this.comicsId,
    this.comicsTitle,
    this.coverImg,
    this.createdAt,
    this.domain,
    this.fakeLikes,
    this.fakeWatchTimes,
    this.info,
    this.isBooking,
    this.isEnd,
    this.isLike,
    this.lastReadChapterId,
    this.logo,
    this.nickName,
    this.price,
    this.stationList,
    this.tagList,
    this.updatedAt,
    this.userId,
    this.watchCondition,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('authorName', this.authorName)
      ..put('backImg', this.backImg)
      ..put('chapterList', this.chapterList?.map((e) => e.toJson()).toList())
      ..put('chapterNewNum', this.chapterNewNum)
      ..put('classList', this.classList?.map((e) => e.toJson()).toList())
      ..put('comicsId', this.comicsId)
      ..put('comicsTitle', this.comicsTitle)
      ..put('coverImg', this.coverImg)
      ..put('createdAt', this.createdAt)
      ..put('domain', this.domain)
      ..put('fakeLikes', this.fakeLikes)
      ..put('fakeWatchTimes', this.fakeWatchTimes)
      ..put('info', this.info)
      ..put('isBooking', this.isBooking)
      ..put('isEnd', this.isEnd)
      ..put('isLike', this.isLike)
      ..put('lastReadChapterId', this.lastReadChapterId)
      ..put('logo', this.logo)
      ..put('nickName', this.nickName)
      ..put('price', this.price)
      ..put('stationList', this.stationList?.map((e) => e.toJson()).toList())
      ..put('tagList', this.tagList?.map((e) => e.toJson()).toList())
      ..put('updatedAt', this.updatedAt)
      ..put('userId', this.userId)
      ..put('watchCondition', this.watchCondition);
  }

  ComicsDetailModel.fromJson(Map<String, dynamic> json) {
    this.authorName = json.asString('authorName');
    this.backImg = json.asString('backImg');
    this.chapterList = json
        .asList<Map<String, dynamic>>('chapterList')
        ?.map((e) => ChapterList.fromJson(e))
        .toList();
    this.chapterNewNum = json.asInt('chapterNewNum');
    this.classList = json
        .asList<Map<String, dynamic>>('classList')
        ?.map((e) => ClassList.fromJson(e))
        .toList();
    this.comicsId = json.asInt('comicsId');
    this.comicsTitle = json.asString('comicsTitle');
    this.coverImg = json.asString('coverImg');
    this.createdAt = json.asString('createdAt') != null
        ? DateTime.tryParse(json.asString('createdAt')!)
        : null;
    this.domain = json.asString('domain');
    this.fakeLikes = json.asInt('fakeLikes');
    this.fakeWatchTimes = json.asInt('fakeWatchTimes');
    this.info = json.asString('info');
    this.isBooking = json.asBool('isBooking');
    this.isEnd = json.asBool('isEnd');
    this.isLike = json.asBool('isLike');
    this.lastReadChapterId = json.asInt('lastReadChapterId');
    this.logo = json.asString('logo');
    this.nickName = json.asString('nickName');
    this.price = json.asInt('price');
    this.stationList = json
        .asList<Map<String, dynamic>>('stationList')
        ?.map((e) => StationList.fromJson(e))
        .toList();
    this.tagList = json
        .asList<Map<String, dynamic>>('tagList')
        ?.map((e) => TagList.fromJson(e))
        .toList();
    this.updatedAt = json.asString('updatedAt') != null
        ? DateTime.tryParse(json.asString('updatedAt')!)
        : null;
    this.userId = json.asInt('userId');
    this.watchCondition = json.asInt('watchCondition');
  }

  static ComicsDetailModel toBean(Map<String, dynamic> json) =>
      ComicsDetailModel.fromJson(json);

  ComicsDetailModel copyWith({
    String? authorName,
    String? backImg,
    List<ChapterList>? chapterList,
    int? chapterNewNum,
    List<ClassList>? classList,
    int? comicsId,
    String? comicsTitle,
    String? coverImg,
    DateTime? createdAt,
    String? domain,
    int? fakeLikes,
    int? fakeWatchTimes,
    String? info,
    bool? isBooking,
    bool? isEnd,
    bool? isLike,
    int? lastReadChapterId,
    String? logo,
    String? nickName,
    int? price,
    List<StationList>? stationList,
    List<TagList>? tagList,
    DateTime? updatedAt,
    int? userId,
    int? watchCondition,
  }) {
    return ComicsDetailModel(
      authorName: authorName ?? this.authorName,
      backImg: backImg ?? this.backImg,
      chapterList: chapterList ?? this.chapterList,
      chapterNewNum: chapterNewNum ?? this.chapterNewNum,
      classList: classList ?? this.classList,
      comicsId: comicsId ?? this.comicsId,
      comicsTitle: comicsTitle ?? this.comicsTitle,
      coverImg: coverImg ?? this.coverImg,
      createdAt: createdAt ?? this.createdAt,
      domain: domain ?? this.domain,
      fakeLikes: fakeLikes ?? this.fakeLikes,
      fakeWatchTimes: fakeWatchTimes ?? this.fakeWatchTimes,
      info: info ?? this.info,
      isBooking: isBooking ?? this.isBooking,
      isEnd: isEnd ?? this.isEnd,
      isLike: isLike ?? this.isLike,
      lastReadChapterId: lastReadChapterId ?? this.lastReadChapterId,
      logo: logo ?? this.logo,
      nickName: nickName ?? this.nickName,
      price: price ?? this.price,
      stationList: stationList ?? this.stationList,
      tagList: tagList ?? this.tagList,
      updatedAt: updatedAt ?? this.updatedAt,
      userId: userId ?? this.userId,
      watchCondition: watchCondition ?? this.watchCondition,
    );
  }
}
