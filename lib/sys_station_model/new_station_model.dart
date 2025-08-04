import 'package:json2dart_safe/json2dart.dart';

class NewStationModel{
  String? app;
  String? id;
  int? sortNum;
  int? stationId;
  String? stationName;
  int? type;

  NewStationModel({this.app,this.id,this.sortNum,this.stationId,this.stationName,this.type,});

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('app',this.app)
      ..put('id',this.id)
      ..put('sortNum',this.sortNum)
      ..put('stationId',this.stationId)
      ..put('stationName',this.stationName)
      ..put('type',this.type);
  }

  NewStationModel.fromJson(Map<String, dynamic> json) {
    this.app=json.asString('app');
    this.id=json.asString('id');
    this.sortNum=json.asInt('sortNum');
    this.stationId=json.asInt('stationId');
    this.stationName=json.asString('stationName');
    this.type=json.asInt('type');
  }

  static NewStationModel toBean(Map<String, dynamic> json) => NewStationModel.fromJson(json);
}