import 'package:json2dart_safe/json2dart.dart';

class StationList {
  int? stationId;
  String? stationName;

  StationList({
    this.stationId,
    this.stationName,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('stationId', this.stationId)
      ..put('stationName', this.stationName);
  }

  StationList.fromJson(Map<String, dynamic> json) {
    this.stationId = json.asInt('stationId');
    this.stationName = json.asString('stationName');
  }

  static StationList toBean(Map<String, dynamic> json) =>
      StationList.fromJson(json);
}
