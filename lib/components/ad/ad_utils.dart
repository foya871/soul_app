import 'dart:math';

import 'package:collection/collection.dart';
import 'package:get/get.dart';
import 'package:soul_app/services/storage_service.dart';

import 'ad_enum.dart';
import 'ad_info_model.dart';

class AdUtils {
  //单例模式
  static final AdUtils _instance = AdUtils._internal();

  factory AdUtils() {
    return _instance;
  }

  AdUtils._internal();

  List<AdInfoModel> get ads => Get.find<StorageService>().ads ?? [];

  final adModelIndex = -1;

  bool isAdModelIndex(int i) => i == adModelIndex;

  /// 根据类型获取权重
  AdInfoModel? getAdInfo(AdApiType type) {
    if (type == AdApiType.INVALID) return null;
    if (ads.isEmpty) return null;
    var result = ads.where((e) => e.adPlace == type.name).toList();
    if (result.isEmpty) return null;
    result.sort(
        (a, b) => (a.importanceNum ?? 0).compareTo((b.importanceNum ?? 0)));
    final weights = result.map((e) => e.importanceNum ?? 0).toList();
    final sum = weights.reduce((a, b) => a + b);
    final random = Random().nextInt(sum);

    var index = 0;
    weights.forEachIndexed((index, e) {
      ///
      final arr = weights.sublist(0, index + 1);
      final temSum = arr.reduce((a, b) => a + b);
      result[index].weightSum = temSum;
    });
    //安全值判断处理
    index = result.indexWhere((e) => (e.weightSum ?? 0) >= random);
    if (index == -1) index = 0;
    return result[index];
  }

  ///获取广告插入间隔的权重
  int getInsertWeight(AdApiType type) {
    if (ads.isEmpty) return 5;
    final item = ads.firstWhereOrNull((e) => e.adPlace == type.name);
    if (item == null) return 5;
    final num = item.insertIntervalsNum ?? 0;
    if (num == 0) return 5;
    return num;
  }

  ///根据顺序加载广告
  List<AdInfoModel> getAdLoadInOrder(AdApiType type) {
    if (ads.isEmpty) return [];
    final items = ads.where((e) => e.adPlace == type.name).toList();
    return items;
  }

  int withAdLength(int modelsLength, {required int interval}) {
    if (interval == 0) return modelsLength;
    return modelsLength + modelsLength ~/ interval;
  }

  dynamic modelByBuildIndex<T>(int buildIndex,
      {required List<T> models,
      required int interval,
      required AdApiType place}) {
    final modelIndex = buildIndexToModelIndex(buildIndex, interval: interval);
    final isAd = isAdModelIndex(modelIndex);
    return isAd ? place : models[modelIndex];
  }

  int buildIndexToModelIndex(int buildIndex, {required int interval}) {
    if (interval == 0) return buildIndex;
    if ((buildIndex + 1) % (interval + 1) == 0) {
      return adModelIndex;
    }
    return buildIndex - (buildIndex ~/ (interval + 1));
  }
}

final adHelper = AdUtils();
