import 'package:json2dart_safe/json2dart.dart';

import 'comics_base_list.dart';
import 'game_res_list.dart';

class ComicsStationModel {
  List<ComicsBaseList>? comicsBaseList;
  DateTime? createdAt;
  List<GameResList>? gameResList;
  String? id;
  String? info;
  int? sortNum;
  int? stationId;
  String? stationName;
  bool? status;
  int? type;
  DateTime? updatedAt;
  int? workNum;

  ComicsStationModel({
    this.comicsBaseList,
    this.createdAt,
    this.gameResList,
    this.id,
    this.info,
    this.sortNum,
    this.stationId,
    this.stationName,
    this.status,
    this.type,
    this.updatedAt,
    this.workNum,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('comicsBaseList',
          this.comicsBaseList?.map((e) => e.toJson()).toList())
      ..put('createdAt', this.createdAt)
      ..put('gameResList', this.gameResList?.map((e) => e.toJson()).toList())
      ..put('id', this.id)
      ..put('info', this.info)
      ..put('sortNum', this.sortNum)
      ..put('stationId', this.stationId)
      ..put('stationName', this.stationName)
      ..put('status', this.status)
      ..put('type', this.type)
      ..put('updatedAt', this.updatedAt)
      ..put('workNum', this.workNum);
  }

  ComicsStationModel.fromJson(Map<String, dynamic> json) {
    this.comicsBaseList = json
        .asList<Map<String, dynamic>>('comicsBaseList')
        ?.map((e) => ComicsBaseList.fromJson(e))
        .toList();
    this.createdAt = json.asString('createdAt') != null
        ? DateTime.tryParse(json.asString('createdAt')!)
        : null;
    this.gameResList = json
        .asList<Map<String, dynamic>>('gameResList')
        ?.map((e) => GameResList.fromJson(e))
        .toList();
    this.id = json.asString('id');
    this.info = json.asString('info');
    this.sortNum = json.asInt('sortNum');
    this.stationId = json.asInt('stationId');
    this.stationName = json.asString('stationName');
    this.status = json.asBool('status');
    this.type = json.asInt('type');
    this.updatedAt = json.asString('updatedAt') != null
        ? DateTime.tryParse(json.asString('updatedAt')!)
        : null;
    this.workNum = json.asInt('workNum');
  }

  static ComicsStationModel toBean(Map<String, dynamic> json) =>
      ComicsStationModel.fromJson(json);
}
