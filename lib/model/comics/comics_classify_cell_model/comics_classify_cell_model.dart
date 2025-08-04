import 'package:json2dart_safe/json2dart.dart';

class ComicsClassifyCellModel {
  int? classId;
  DateTime? createdAt;
  String? id;
  String? logo;
  int? sortNum;
  int? status;
  String? title;
  int? type;
  DateTime? updatedAt;

  ComicsClassifyCellModel({
    this.classId,
    this.createdAt,
    this.id,
    this.logo,
    this.sortNum,
    this.status,
    this.title,
    this.type,
    this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('classId', this.classId)
      ..put('createdAt', this.createdAt)
      ..put('id', this.id)
      ..put('logo', this.logo)
      ..put('sortNum', this.sortNum)
      ..put('status', this.status)
      ..put('title', this.title)
      ..put('type', this.type)
      ..put('updatedAt', this.updatedAt);
  }

  ComicsClassifyCellModel.fromJson(Map<String, dynamic> json) {
    this.classId = json.asInt('classId');
    this.createdAt = json.asString('createdAt') != null
        ? DateTime.tryParse(json.asString('createdAt')!)
        : null;
    this.id = json.asString('id');
    this.logo = json.asString('logo');
    this.sortNum = json.asInt('sortNum');
    this.status = json.asInt('status');
    this.title = json.asString('title');
    this.type = json.asInt('type');
    this.updatedAt = json.asString('updatedAt') != null
        ? DateTime.tryParse(json.asString('updatedAt')!)
        : null;
  }

  static ComicsClassifyCellModel toBean(Map<String, dynamic> json) =>
      ComicsClassifyCellModel.fromJson(json);
}
