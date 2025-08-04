import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:soul_app/model/comics/comics_station_model/comics_base_list.dart';

class ComicsListByStationPageController extends GetxController {
  ComicsListByStationPageController(
      {required this.stationName, required this.stationId});

  final String stationName;
  final int stationId;

  final List<(String, int)> orderTypes = [
    ("最多观看", 1),
    ("最新更新", 2),
    ("最多收藏", 3)
  ];
}
