/*
 * @Author: wangdazhuang
 * @Date: 2025-02-18 21:00:57
 * @LastEditTime: 2025-03-14 16:07:58
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /soul_app/lib/views/home/home_controller.dart
 */
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:soul_app/components/easy_toast.dart';
import 'package:soul_app/http/service/api_service.dart';
import 'package:soul_app/model/sys_site_domain_manager_model/sys_site_domain_manager_model.dart';
import 'package:soul_app/sys_station_model/new_station_model.dart';
import 'package:soul_app/sys_station_model/sys_station_model.dart';
import 'package:universal_html/html.dart';

class HomePageController extends GetxController
    with GetTickerProviderStateMixin {
  final tabInitIndex = 0.obs;

  final stationList = <NewStationModel>[].obs;

  late TabController tabController;

  final siteDomain = ''.obs;

  final _isFetchStationListIng = false.obs;

  void changeTab(int index) {
    tabInitIndex.value = index;
  }

  @override
  void onInit() {
    final tab = Get.parameters['home_tab_index'] ?? '0';
    tabInitIndex.value = int.parse(tab);
    tabController = TabController(length: stationList.length, vsync: this);

    if (stationList.isEmpty && !_isFetchStationListIng.value) {
      _initStationList();
    }

    if (siteDomain.isEmpty) {
      _initSiteDomain();
    }
    super.onInit();
  }

  _initStationList() async {
    try {
      _isFetchStationListIng.value = true;
      List<NewStationModel>? res = await httpInstance.get(
        url: "all/ad/station/list",
        complete: NewStationModel.fromJson,
      );
      debugPrint(res.toString());

      if (res != null) {
        stationList.value = res;
        tabController = TabController(length: stationList.length, vsync: this);

        debugPrint(res.toString());
        if (kIsWeb) {
          window.console.log(res);
        }
      }
    } finally {
      _isFetchStationListIng.value = false;
    }
  }

  _initSiteDomain() async {
    SysSiteDomainManagerModel res =
        await httpInstance.get<SysSiteDomainManagerModel>(
      url: "sys/siteDomain",
      complete: SysSiteDomainManagerModel.fromJson,
    );
    if (res.domain != null) {
      siteDomain.value = res.domain ?? '';
    }
  }
}
