import 'package:get/get.dart';
import 'package:soul_app/modules/comics_station_list/controller.dart';
import 'package:soul_app/views/entertainment/game/game_page_controller.dart';
import 'package:soul_app/views/entertainment/novel/novel_page_controller.dart';

import 'controller.dart';

class ComicsHomeModuleBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ComicsHomeModuleController());
    Get.lazyPut(() => ComicsStationListModuleController());
    Get.lazyPut(() => NovelPageController());
    Get.lazyPut(() => GamePageController());
  }
}
