import 'package:json2dart_safe/json2dart.dart';
import 'package:soul_app/model/community/community_model.dart';
import 'package:soul_app/model/video_base_model.dart';

class SearchVideoModel {
  List<VideoBaseModel>? videoList;
  String? domain;
  List<CommunityModel>? dynamicList;
  SearchVideoModel({this.videoList, this.domain, dynamicList});

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('videoList', this.videoList)
      ..put('domain', this.domain);
  }

  SearchVideoModel.fromJson(Map<String, dynamic> json) {
    videoList = json.asList<VideoBaseModel>('videoList', VideoBaseModel.toBean);
    dynamicList =
        json.asList<CommunityModel>('dynamicList', CommunityModel.toBean);
    this.domain = json.asString('domain');
  }

  static SearchVideoModel toBean(Map<String, dynamic> json) =>
      SearchVideoModel.fromJson(json);
}
