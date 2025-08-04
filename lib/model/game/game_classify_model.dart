import 'package:json2dart_safe/json2dart.dart';

class GameClassifyModel {
  int? gameCollectionId;
  String? gameCollectionName;

  GameClassifyModel({
    this.gameCollectionId,
    this.gameCollectionName,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('gameCollectionId', this.gameCollectionId)
      ..put('gameCollectionName', this.gameCollectionName);
  }

  GameClassifyModel.fromJson(Map<String, dynamic> json) {
    this.gameCollectionId = json.asInt('gameCollectionId');
    this.gameCollectionName = json.asString('gameCollectionName');
  }

  static GameClassifyModel toBean(Map<String, dynamic> json) =>
      GameClassifyModel.fromJson(json);
}
