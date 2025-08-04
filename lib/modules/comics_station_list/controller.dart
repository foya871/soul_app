import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:soul_app/http/service/api_service.dart';
import 'package:soul_app/model/comics/comics_station_model/comics_station_model.dart';

class ComicsStationListModuleController extends GetxController {
  // final RxList<ComicsStationModel> comicsStationList =
  //     <ComicsStationModel>[].obs;

  final PagingController<int, ComicsStationModel> pagingController =
      PagingController(firstPageKey: 0);

  Future<void> getComicsStationList() async {
    try {
      List<ComicsStationModel>? response = await httpInstance.get(
          url: "comics/station/getComicsStations",
          complete: ComicsStationModel.fromJson);
      if (response != null) {
        // comicsStationList.addAll(response);
        pagingController.appendLastPage(response);
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  @override
  void onInit() {
    getComicsStationList();
    super.onInit();
  }
}
