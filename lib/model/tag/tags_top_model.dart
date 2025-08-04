import 'dart:convert';

/// 根响应对象
class RootResponse {
  final int code;
  final String msg;
  final List<ClassifyItem> data;

  RootResponse({
    required this.code,
    required this.msg,
    required this.data,
  });

  factory RootResponse.fromJson(Map<String, dynamic> json) {
    return RootResponse(
      code: json['code'] ?? 0,
      msg: json['msg'] ?? '',
      data: (json['data'] as List<dynamic>?)?.map((e) => ClassifyItem.fromJson(e)).toList() ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'msg': msg,
      'data': data.map((e) => e.toJson()).toList(),
    };
  }
}

/// 分类项对象
class ClassifyItem {
  final String id;
  final int classifyTopId;
  final String classifyTopTitle;
  final List<TagsBase> tagsBases;

  ClassifyItem({
    required this.id,
    required this.classifyTopId,
    required this.classifyTopTitle,
    required this.tagsBases,
  });

  factory ClassifyItem.fromJson(Map<String, dynamic> json) {
    return ClassifyItem(
      id: json['id'] ?? '',
      classifyTopId: json['classifyTopId'] ?? 0,
      classifyTopTitle: json['classifyTopTitle'] ?? '',
      tagsBases: (json['tagsBases'] as List<dynamic>?)?.map((e) => TagsBase.fromJson(e)).toList() ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'classifyTopId': classifyTopId,
      'classifyTopTitle': classifyTopTitle,
      'tagsBases': tagsBases.map((e) => e.toJson()).toList(),
    };
  }
}

/// 标签基础对象
class TagsBase {
  final String id;
  final int tagsId;
  final String tagsTitle;
  final List<int> classifyId;
  final List<int> classifyTopId;
  final int sortNum;
  final int mark;
  final bool status;
  final DateTime createdAt;
  final DateTime updatedAt;

  TagsBase({
    required this.id,
    required this.tagsId,
    required this.tagsTitle,
    required this.classifyId,
    required this.classifyTopId,
    required this.sortNum,
    required this.mark,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory TagsBase.fromJson(Map<String, dynamic> json) {
    return TagsBase(
      id: json['id'] ?? '',
      tagsId: json['tagsId'] ?? 0,
      tagsTitle: json['tagsTitle'] ?? '',
      classifyId: List<int>.from(json['classifyId'] ?? []),
      classifyTopId: List<int>.from(json['classifyTopId'] ?? []),
      sortNum: json['sortNum'] ?? 0,
      mark: json['mark'] ?? 0,
      status: json['status'] ?? false,
      createdAt: _parseDateTime(json['createdAt'] ?? ''),
      updatedAt: _parseDateTime(json['updatedAt'] ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'tagsId': tagsId,
      'tagsTitle': tagsTitle,
      'classifyId': classifyId,
      'classifyTopId': classifyTopId,
      'sortNum': sortNum,
      'mark': mark,
      'status': status,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  /// 解析ISO 8601格式的日期时间
  static DateTime _parseDateTime(String dateTimeStr) {
    try {
      return DateTime.parse(dateTimeStr);
    } catch (e) {
      return DateTime.now();
    }
  }
}