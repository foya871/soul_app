import 'package:get/get.dart';
import 'package:soul_app/components/diolog/loading/loading_view.dart';
import 'package:soul_app/http/api/api.dart';
import 'package:soul_app/routes/routes.dart';

import '../../../components/common_permission_alert.dart';
import '../../../components/diolog/dialog.dart';
import '../../../model/game/game_model.dart';
import '../../../services/user_service.dart';
import '../../../utils/app_utils.dart';

class GameDetailPageController extends GetxController {
  final userService = Get.find<UserService>();
  var gameId = 0;
  Rx<GameModel> gameDetail = GameModel().obs;
  var isFavorite = false.obs; // 是否收藏

  List<(String, int)> type = [('全部', 0), ('安卓', 1), ('PC', 2), ('IOS', 3)];
  var isUnlock = false.obs; // 是否解锁
  RxList<String> gamePics = <String>[].obs; // 游戏图片列表

  @override
  void onInit() {
    gameId = Get.arguments;
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    getGameDetail();
  }

  ///获取游戏详情
  getGameDetail() {
    LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          final response = await Api.getGameDetails(gameId);
          if (response != null) {
            gameDetail.value = response;
            isFavorite.value = response.isFavorite ?? false;
            isUnlock.value = response.isLock ?? false;
            gamePics.assignAll(response.publicityList ?? []);
          }
        });
  }

  ///收藏和取消收藏
  void toggleFavorite() {
    if (gameDetail.value.gameId == null) {
      return;
    }
    LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          final response = await Api.gameFavoriteOrCancel(
            gameId,
            isFavorite.value ? 0 : 1,
          );
          if (response) {
            isFavorite.value = !isFavorite.value;
            gameDetail.value.isFavorite = isFavorite.value;
          }
        });
  }

  ///购买游戏
  buyGame() {
    // if((userService.assets.gold??0)<=0){
    //   permission_alert(Get.context!,
    //       desc: "余额不足,请前往充值", oktitle: "去充值", okAction: () => Get.toVip(tabInitIndex: 1));
    //   return;
    // }
    if (gameDetail.value.gameId == null) {
      return;
    }
    LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          final response = await Api.buyGame(gameId);
          if (response != null) {
            getGameDetail();
          }
        });
  }

  String getHotType(List<int> list) {
    if (list.isEmpty) return '';

    final selectedTypes =
        type.where((t) => list.contains(t.$2)).map((t) => t.$1).join('/');

    return selectedTypes;
  }

  copyUrl(int type, String platform) {
    if (gameDetail.value.downUrl != null &&
        gameDetail.value.downUrl!.isNotEmpty) {
      AppUtils.copyToClipboard(gameDetail.value.downUrl ?? '');
    } else if (gameDetail.value.pcDownUrl != null &&
        gameDetail.value.pcDownUrl!.isNotEmpty) {
      AppUtils.copyToClipboard(gameDetail.value.pcDownUrl ?? '');
    } else {
      showToast("暂无下载链接");
    }
  }
}
