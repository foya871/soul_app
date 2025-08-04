import 'package:get/get.dart';
import 'package:soul_app/components/diolog/dialog.dart';
import 'package:soul_app/generate/app_image_path.dart';
import 'package:soul_app/http/service/api_service.dart';
import 'package:soul_app/model/announcement/announcement.dart';
import 'package:soul_app/model/mine/mine_tabconfigs_model.dart';
import 'package:soul_app/routes/routes.dart';
import 'package:soul_app/utils/ad_jump.dart';
import 'package:tuple/tuple.dart';

import '../../services/user_service.dart';

class MinePageController extends GetxController {
  final userService = Get.find<UserService>();
  var isFirstShow = false.obs;
  List<Tuple2> myFunctions = [];

  ///活动
  Rx<MineTabconfigsModel> activityConfig = MineTabconfigsModel().obs;

  ///促销
  Rx<MineTabconfigsModel> promotionConfig = MineTabconfigsModel().obs;

  String appUrl = "";

  @override
  void onInit() {
    super.onInit();
    initViewDatas();
    getAppUrl();
    if (GetPlatform.isAndroid) {
      if (!isFirstShow.value &&
          (userService.user.account != null &&
              userService.user.account!.isNotEmpty)) {
        isFirstShow.value == true;
      }
    }
  }

  void initViewDatas() {
    ///加载 我的 相关的功能
    myFunctions.add(const Tuple2(AppImagePath.mine_user_money, "金币充值"));
    myFunctions.add(const Tuple2(AppImagePath.mine_user_publish, "我的发布"));
    myFunctions.add(const Tuple2(AppImagePath.mine_user_follow, "我的喜欢"));
    myFunctions.add(const Tuple2(AppImagePath.mine_user_message, "我的消息"));
    myFunctions.add(const Tuple2(AppImagePath.mine_user_vip, "会员兑换"));
    myFunctions.add(const Tuple2(AppImagePath.mine_user_share, "分享推广"));
    myFunctions.add(const Tuple2(AppImagePath.mine_user_custom_fans, "官方粉丝群"));
    myFunctions.add(const Tuple2(AppImagePath.mine_user_custom, "在线客服"));
    myFunctions.add(const Tuple2(AppImagePath.mine_user_ai, "SoulAI"));
    myFunctions.add(const Tuple2(AppImagePath.mine_user_focus, "我的关注"));
    myFunctions.add(const Tuple2(AppImagePath.mine_user_game, "解锁游戏"));
    myFunctions.add(const Tuple2(AppImagePath.mine_user_live, "热门直播"));
  }

  onClick(String title) {
    switch (title) {
      case 'SoulAI':
        jump2Ai();
        break;
      case '设置':
        // Get.toNamed(Routes.settingpage);
        Get.toNamed(Routes.edituserinfo);
        break;
      case '签到':
        Get.toShare(tabIndex: 1);
        break;
      case '登录':
        Get.toNamed(Routes.loginregist);
        break;
      case '编辑资料':
        Get.toNamed(Routes.edituserinfo);
        break;
      case '官方粉丝群':
        Get.toNamed(Routes.mine_fans_followers, parameters: {'title': "官方粉丝群"});
        break;
      case '我的关注':
        Get.toNamed(Routes.mine_fans_followers, parameters: {'title': "关注"});
        break;
      case 'VIP':
        Get.toVip(tabInitIndex: 0);
        break;
      case '金币充值':
        Get.toVip(tabInitIndex: 1);
        break;
      case '分享推广':
        Get.toShare();
        break;
      case '我的发布':
        Get.toNamed(Routes.minesrelease);
        break;

      case '我的消息':
        Get.toNamed(Routes.minemessage);
        break;
      case '我的喜欢':
        Get.toNamed(Routes.favorite);
        break;

      case '在线客服':
        kOnLineService();
        break;
      case '解锁游戏':
        Get.toNamed(Routes.buggame);
        break;
      case '热门直播':
        Get.toNamed(Routes.communityLive);
        break;
      case '应用中心':
        if (appUrl.isEmpty) {
          showToast("暂无应用推荐");
        } else {
          jumpExternalAddress(appUrl, null);
        }
        break;

      case '兑换会员':
        Get.toNamed(Routes.exchangevippage);
        break;
      case '会员兑换':
        Get.toNamed(Routes.mine_vip_exchange);
        break;
      case '邀请码':
        Get.toNamed(Routes.invitecodepage);
        break;
      default:
        break;
    }
  }

  Future<void> getAppUrl() async {
    final ann = await httpInstance.get<AnnouncementModel>(
        url: 'sys/ann', complete: AnnouncementModel.fromJson);
    if (ann is AnnouncementModel) {
      appUrl = ann.appCenterUrl!;
    }
  }
}
