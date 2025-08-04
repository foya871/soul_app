import 'package:json2dart_safe/json2dart.dart';

import 'class_list.dart';
import 'station_list.dart';
import 'tag_list.dart';

class ComicsCellModel {
  String? authorName;
  String? backImg;
  int? chapterNewNum;
  List<ClassList>? classList;
  int? comicsId;
  String? comicsTitle;
  String? coverImg;
  DateTime? createdAt;
  int? fakeLikes;
  int? fakeWatchTimes;
  String? id;
  String? info;
  bool? isEnd;
  String? logo;
  String? nickName;
  int? price;
  int? realLikes;
  int? realWatchTimes;
  bool? recommend;
  DateTime? sortAt;
  List<StationList>? stationList;
  int? stationSort;
  int? status;
  List<TagList>? tagList;
  DateTime? updatedAt;
  int? userId;
  int? watchCondition;

  ComicsCellModel({
    this.authorName,
    this.backImg,
    this.chapterNewNum,
    this.classList,
    this.comicsId,
    this.comicsTitle,
    this.coverImg,
    this.createdAt,
    this.fakeLikes,
    this.fakeWatchTimes,
    this.id,
    this.info,
    this.isEnd,
    this.logo,
    this.nickName,
    this.price,
    this.realLikes,
    this.realWatchTimes,
    this.recommend,
    this.sortAt,
    this.stationList,
    this.stationSort,
    this.status,
    this.tagList,
    this.updatedAt,
    this.userId,
    this.watchCondition,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('authorName', this.authorName)
      ..put('backImg', this.backImg)
      ..put('chapterNewNum', this.chapterNewNum)
      ..put('classList', this.classList?.map((e) => e.toJson()).toList())
      ..put('comicsId', this.comicsId)
      ..put('comicsTitle', this.comicsTitle)
      ..put('coverImg', this.coverImg)
      ..put('createdAt', this.createdAt)
      ..put('fakeLikes', this.fakeLikes)
      ..put('fakeWatchTimes', this.fakeWatchTimes)
      ..put('id', this.id)
      ..put('info', this.info)
      ..put('isEnd', this.isEnd)
      ..put('logo', this.logo)
      ..put('nickName', this.nickName)
      ..put('price', this.price)
      ..put('realLikes', this.realLikes)
      ..put('realWatchTimes', this.realWatchTimes)
      ..put('recommend', this.recommend)
      ..put('sortAt', this.sortAt)
      ..put('stationList', this.stationList?.map((e) => e.toJson()).toList())
      ..put('stationSort', this.stationSort)
      ..put('status', this.status)
      ..put('tagList', this.tagList?.map((e) => e.toJson()).toList())
      ..put('updatedAt', this.updatedAt)
      ..put('userId', this.userId)
      ..put('watchCondition', this.watchCondition);
  }

  ComicsCellModel.fromJson(Map<String, dynamic> json) {
    this.authorName = json.asString('authorName');
    this.backImg = json.asString('backImg');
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
    this.fakeLikes = json.asInt('fakeLikes');
    this.fakeWatchTimes = json.asInt('fakeWatchTimes');
    this.id = json.asString('id');
    this.info = json.asString('info');
    this.isEnd = json.asBool('isEnd');
    this.logo = json.asString('logo');
    this.nickName = json.asString('nickName');
    this.price = json.asInt('price');
    this.realLikes = json.asInt('realLikes');
    this.realWatchTimes = json.asInt('realWatchTimes');
    this.recommend = json.asBool('recommend');
    this.sortAt = json.asString('sortAt') != null
        ? DateTime.tryParse(json.asString('sortAt')!)
        : null;
    this.stationList = json
        .asList<Map<String, dynamic>>('stationList')
        ?.map((e) => StationList.fromJson(e))
        .toList();
    this.stationSort = json.asInt('stationSort');
    this.status = json.asInt('status');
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

  static ComicsCellModel toBean(Map<String, dynamic> json) =>
      ComicsCellModel.fromJson(json);
}
