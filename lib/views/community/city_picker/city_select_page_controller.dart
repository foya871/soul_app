import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../http/api/api.dart';
import '../../../model/community/city_list_model.dart';
import '../../../model/community/city_model.dart';
import '../../../services/storage_service.dart';

class CitySelectPageController extends GetxController {
  final storageService = Get.find<StorageService>();
  var scrollController = ScrollController();
  var cityList = <CityModel>[].obs;
  var letterIndex = <String>[].obs;

  var currentCity = '全国';
  @override
  void onInit() {
    if (Get.arguments != null && Get.arguments is String) {
      currentCity = Get.arguments;
    }

    final json = storageService.city;
    if (json == null) {
      getCity();
      return;
    }

    CityListModel model =
        CityListModel.fromJson(Map<String, dynamic>.from(json));
    cityList.value = model.listRegion ?? [];
    if (cityList.isNotEmpty) {
      cityList.value = cityList.where((e) => e.initial != null).toList();
      initCity();
    } else {
      getCity();
    }

    super.onInit();
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }

  Future getCity() async {
    final result = await Api.getCity();

    if (result != null) {
      storageService.setCity(result);
      cityList.value = result.listRegion ?? [];
      if (cityList.isNotEmpty) {
        cityList.value = cityList.where((e) => e.initial != null).toList();
        initCity();
      }
    }
  }

  Future initCity() async {
    cityList.sort((a, b) => a.initial!.compareTo(b.initial!));
    cityList.insert(0, CityModel.recommend());
    for (int i = 0; i < cityList.length; i++) {
      final model = cityList[i];
      String initial = model.initial!.toUpperCase();
      if (!letterIndex.contains(initial)) {
        letterIndex.add(initial);
      }
    }
  }
}
