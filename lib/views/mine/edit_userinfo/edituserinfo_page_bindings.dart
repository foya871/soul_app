import 'package:get/get.dart';
import 'package:soul_app/views/mine/edit_userinfo/edit_userinfo_controller.dart';

class EditUserInfoPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => EditUserInfoController());
  }
}
