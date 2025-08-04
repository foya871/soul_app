/*
 * @Author: wdz
 * @Date: 2025-06-13 21:05:59
 * @LastEditTime: 2025-06-18 09:26:38
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /soul_app/lib/views/entertainment/bindings.dart
 */
import 'package:get/get.dart';
import 'package:soul_app/modules/comics_home/bindings.dart';

import 'controller.dart';

class EntertainmentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => EntertainmentController());
    ComicsHomeModuleBinding().dependencies();
  }
}
