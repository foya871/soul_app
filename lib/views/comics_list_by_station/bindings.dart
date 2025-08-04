import 'package:get/get.dart';

import 'controller.dart';

class ComicsListByStationPageControllerBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ComicsListByStationPageController(
          stationName: Get.arguments['stationName'] ?? '',
          stationId: Get.arguments['stationId'] ?? 0,
        ));
  }
}
