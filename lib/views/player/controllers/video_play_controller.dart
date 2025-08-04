/*
 * @Author: wangdazhuang
 * @Date: 2024-08-19 11:56:27
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /soul_app/lib/views/player/controllers/video_play_controller.dart
 */

import 'dart:async';
import 'dart:math';
import 'dart:ui';
import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:soul_app/components/ad/ad.dart';

import '../../../components/announcement/vertical_group_ads.dart';
import '../../../components/common_permission_alert.dart';
import '../../../components/diolog/dialog.dart';
import '../../../components/diolog/loading/loading_view.dart';
import '../../../env/environment_service.dart';
import '../../../http/api/api.dart';
import '../../../model/play/cdn_model.dart';
import '../../../model/play/video_detail_model.dart';
import '../../../model/video_base_model.dart';
import '../../../routes/routes.dart';
import '../../../services/user_service.dart';
import '../../../utils/enum.dart';
import '../../../utils/logger.dart';

class VideoPlayController extends GetxController
    with StateMixin, GetSingleTickerProviderStateMixin {
  static const aspRatio = 400 / 236.0;
  static double get videoH => Get.width / aspRatio;
  bool playerInitialized = false;
  late TabController tabController;

  VideoDetail currentVideo = VideoDetail.fromJson({});
  List<VideoBaseModel> guessLikeItems = List<VideoBaseModel>.of([]);

  List<CdnRsp> lines = [];
  bool showTip = false;

  VideoController? playerVC;
  Player? player;
  String currentLindId = '';
  StreamSubscription<Duration>? _postionSubs;
  StreamSubscription<bool>? _completePosSubs;
  StreamSubscription<bool>? _playingSubs;

  ///左下角倒计时广告
  int markAdTimerCount = 0;
  bool showMarkAd = false;
  Timer? markAdTimer;
  var markAd = adHelper.getAdInfo(AdApiType.PLAY_PAGE_THUMBNAIL);

  ///全屏倒计时广告
  int fullAdTimerCount = 0;
  bool showFullAd = false;
  Timer? fullAdTimer;
  var fullAd = adHelper.getAdInfo(AdApiType.LONG_VIDEO_PLAY_START);

  ///暂停广告
  AdInfoModel? stopAd;
  bool showStopAd = false;

  UserService get userService => Get.find<UserService>();
  bool _startPlay = false;

  ///左下角小图标广告
  void resetleftBottomAd() {
    markAdTimer?.cancel();
    showMarkAd = false;
    markAd = adHelper.getAdInfo(AdApiType.PLAY_PAGE_THUMBNAIL);
    if (markAd != null) {
      markAdTimerCount = markAd!.minStaySecond ?? 15;
    }
  }

  ///左下角倒计时
  _leftBottomAdCountDown() {
    if (markAd == null || !showMarkAd) return;
    markAdTimer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        if (markAdTimerCount > 0) {
          markAdTimerCount -= 1;
        } else {
          timer.cancel();
        }
        _updateUI();
      },
    );
  }

  ///重置全屏广告
  void resetlFullAd() {
    fullAdTimer?.cancel();
    showFullAd = false;
    fullAd = adHelper.getAdInfo(AdApiType.LONG_VIDEO_PLAY_START);
    if (fullAd != null) {
      fullAdTimerCount = fullAd!.minStaySecond ?? 15;
    }
  }

  ///全屏广告倒计时
  _fullAdCountDown() {
    if (fullAd == null || !showFullAd) return;
    fullAdTimer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        if (fullAdTimerCount > 0) {
          fullAdTimerCount -= 1;
        } else {
          fullAdTimer?.cancel();
        }
        _updateUI();
      },
    );
  }

  ///刷新
  void _updateUI() => update();

  ///暂停广告
  void resetStopAd() {
    final items = adHelper.getAdLoadInOrder(AdApiType.LONG_VIDEO_PAUSE);
    if (items.isNotEmpty) {
      final randomIndex = Random().nextInt(items.length);
      stopAd = items[randomIndex];
    }
  }

  ///切换暂停广告
  setShowStopAd(bool v) {
    showStopAd = v;
    _updateUI();
  }

  ValueNotifier<int> toastIndex = ValueNotifier(0);
  List<Widget> toastList = [];

  ///广告弹框 3个一组的
  void _showAdToast({required VoidCallback dismiss}) async {
    void dismissOrNextAction() {
      if (toastIndex.value == toastList.length - 1) {
        SmartDialog.dismiss();
        dismiss.call();
      } else {
        toastIndex.value += 1;
      }
    }

    final adList =
        adHelper.getAdLoadInOrder(AdApiType.START_POP_UP);
    if (adList.isEmpty) {
      dismiss.call();
      return;
    }
    final items = adList.slices(3);
    if (items.isNotEmpty) {
      for (List<AdInfoModel> arr in items) {
        toastList
            .add(VerticalGroupAds(models: arr, dismiss: dismissOrNextAction));
      }
    }
    SmartDialog.show(
      clickMaskDismiss: false,
      builder: (context) {
        ///构建弹窗
        final filter = ImageFilter.blur(sigmaX: 10, sigmaY: 10.0);
        return BackdropFilter(
          filter: filter,
          child: ValueListenableBuilder(
            valueListenable: toastIndex,
            builder: (context, value, child) {
              return toastList[value];
            },
          ),
        );
      },
    );
  }

  @override
  void onInit() {
    tabController = TabController(length: 2, vsync: this);

    ///广告弹框
    _showAdToast(dismiss: () {
      final videoId = int.tryParse(Get.parameters['id'] ?? '') ?? 0;
      if (videoId != 0) {
        userService.updateAPIAssetsInfo();
        fetchVideoDetailById(videoId);
        _getAllLines();
      }
    });

    super.onInit();
  }

  ///切换播放源
  fetchVideoDetailById(int videoId) async {
    change(null, status: RxStatus.loading());
    resetleftBottomAd();
    resetStopAd();
    resetlFullAd();
    final resp = await Api.fetchVideoDetailById(videoId: videoId);
    change(null, status: RxStatus.success());
    if (resp == null) return;
    currentVideo = resp;
    currentLindId = currentVideo.cdnRes?.id ?? '';
    _changePlayPath(resp.playerPath);
    _getGuessLikeList(videoId: videoId);
  }

  ///覆盖广告
  _showFullAd() {
    showFullAd = true;
    _fullAdCountDown();
    _updateUI();
  }

  ///更换播放源
  _changePlayPath(String videoURL) async {
    _resetAll();
    if (player == null) {
      _initPlayController(videoURL);
    } else {
      await _reportWatch();
      await player?.pause();
      await player?.stop();
      player?.open(Media(videoURL)).then((___) {
        playerInitialized = true;
        _showFullAd();
      });
    }
  }

  void _resetAll() {
    playerInitialized = false;
    showTip = false;
    _startPlay = false;
  }

  ///初始化播放器
  _initPlayController(String videoURL) {
    logger.d("playPath:>>>>$videoURL");
    final config = PlayerConfiguration(
      muted: false, //web下静音可以实现自动播放
      title: '',
      osc: true,
      ready: () {
        playerInitialized = true;
        _showFullAd();
      },
    );
    player = Player(configuration: config);
    playerVC = VideoController(
      player!,
      configuration: VideoControllerConfiguration(
        enableHardwareAcceleration: !GetPlatform.isAndroid,
      ),
    );
    player!.open(Media(videoURL));
    _addVideoListeners();
  }

  void _playPosisionListener(Duration pos) {
    if (!kIsWeb && pos.inMilliseconds > 500 && !_startPlay) {
      _startPlay = true;
      player!.seek(Duration.zero).then((_) {
        player!.play();
      });
    }
  }

  void _playingListener(bool event) {
    if (event) {
      ///正在播放
      if (!showMarkAd && markAdTimerCount > 0) {
        showMarkAd = true;
        _leftBottomAdCountDown();
      }
      if (showStopAd) {
        setShowStopAd(false);
      }
    } else {
      ///暂停了
      if (!showStopAd) {
        setShowStopAd(true);
      }
    }
  }

  void _playCompleteListener(bool event) {
    if (event) {
      if (currentVideo.canWatch == false) {
        showTip = true;
        _updateUI();
      }
    }
  }

  ///添加监听器
  void _addVideoListeners() {
    _postionSubs = player!.stream.position.listen(_playPosisionListener);
    _playingSubs = player!.stream.playing.listen(_playingListener);
    _completePosSubs = player!.stream.completed.listen(_playCompleteListener);
  }

  ///卸载定时器和监听器
  void _unLoadSubscriptions() {
    markAdTimer?.cancel();
    fullAdTimer?.cancel();
    _postionSubs?.cancel();
    _playingSubs?.cancel();
    _completePosSubs?.cancel();
  }

  @override
  void onClose() {
    _unLoadSubscriptions();
    _reportWatch();
    logger.d("destroy called,release memory!");
    player?.dispose();
    super.onClose();
  }

  ///切换线路
  void changeLine(CdnRsp resp) {
    currentLindId = resp.id ?? '';
    _changePlayPath(
      Environment.buildAuthPlayUrlString(
        videoUrl: currentVideo.videoUrl,
        authKey: currentVideo.authKey,
        id: resp.id,
      ),
    );
  }

  ///猜你喜欢
  Future<void> _getGuessLikeList({required int videoId}) async {
    final items = await Api.fetchGuessLikeVideoList(videoId: videoId);
    final arr =
        adHelper.getAdLoadInOrder(AdApiType.ONE_COLUMN_WATERFALL_VERTICAL);
    const gap = 5;
    if (items != null) {
      guessLikeItems.assignAll(items);
      var insertCount = 0;
      if (arr.isNotEmpty) {
        for (var i = 0; i < items.length; i++) {
          if (i > 0 && (i + 1) % gap == 0) {
            ///间隔5个插入一个
            insertCount++;
            final ad = arr[Random().nextInt(arr.length)];
            guessLikeItems.insert(i + insertCount, VideoBaseModel.fromAd(ad));
          }
        }
      }
      _updateUI();
    }
  }

  //点赞
  Future<void> likeAction() async {
    final result = await LoadingView.singleton.wrap(
      context: Get.context!,
      asyncFunction: () async {
        final like = (currentVideo.like ?? false);
        return await Api.toggleVideoLike(currentVideo.videoId ?? 0, like: like);
      },
    );
    if (result) {
      currentVideo.like = !currentVideo.like!;
      currentVideo.fakeLikes = currentVideo.like!
          ? currentVideo.fakeLikes! + 1
          : currentVideo.fakeLikes! - 1;
      _updateUI();
    }
  }

  /// 购买
  Future<void> purVideo() async {
    final result = userService.checkGold(currentVideo.price ?? 0);
    if (!result) {
      permission_alert(Get.context!,
          desc: "余额不足,请前往充值",
          oktitle: "去充值",
          okAction: () => Get.toVip(tabInitIndex: 1));
      return;
    }

    final ok = await LoadingView.singleton.wrap(
      context: Get.context!,
      asyncFunction: () async {
        return await Api.buyVideoAction(videoId: currentVideo.videoId ?? 0);
      },
    );
    if (ok == true) {
      currentVideo.canWatch = true;
      showTip = false;
      showToast('购买成功!');
      fetchVideoDetailById(currentVideo.videoId!);
      userService.updateAPIAssetsInfo();
    }
  }

  /// 获取全部的线路
  Future<void> _getAllLines() async {
    final rsp = await Api.fetchCdnLines();
    if (rsp != null) {
      lines = rsp;
    }
  }

  ///上报观影记录
  Future<void> _reportWatch() async {
    if (player == null) return;
    if (!playerInitialized) return;
    if (currentVideo.canWatch == false) return;
    final pos = player!.state.position.inSeconds;
    if (pos < 5) return;
    Api.uploadWatchRc(
        duration: currentVideo.playTime ?? 0,
        lookType: _lookType(),
        videoId: currentVideo.videoId ?? 0,
        progress: pos);
  }

  ///观看方式 1:免费次数 2：vip观看 3： 金币观看 4：试看
  int _lookType() {
    ///视频类型：0-普通视频 1-VIP视频 2-付费视频
    int n = currentVideo.videoType!;
    switch (n) {
      case 0:
        return 1;
      case 1:
        return 2;
      case 2:
        return 3;
      default:
        return 0;
    }
  }
}
