import 'package:json2dart_safe/json2dart.dart';

class TagList {
  int? tagId;
  String? title;

  TagList({
    this.tagId,
    this.title,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('tagId', this.tagId)
      ..put('title', this.title);
  }

  TagList.fromJson(Map<String, dynamic> json) {
    this.tagId = json.asInt('tagId');
    this.title = json.asString('title');
  }

  static TagList toBean(Map<String, dynamic> json) => TagList.fromJson(json);
}
