import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soul_app/components/ad/ad.dart';

import '../../../../../components/ad_banner/rect_ad.dart';
import '../../../../../components/safe_state.dart';
import '../../../../../generate/app_image_path.dart';
import '../../../../../utils/enum.dart';
import '../../../../../utils/extension.dart';
import '../short_v_p_pause_widget.dart';

class ShortVPPauseAd extends StatefulWidget {
  final VoidCallback play;
  const ShortVPPauseAd({super.key, required this.play});

  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends SafeState<ShortVPPauseAd> {
  AdInfoModel? ad;
  bool _adClosed = false;

  @override
  void initState() {
    ad = adHelper.getAdInfo(AdApiType.LONG_VIDEO_PAUSE);
    super.initState();
  }

  Widget _buildAd() => RectAd(
        ad!,
        width: 160.w,
        height: 98.w,
        fit: BoxFit.cover,
        borderRadius: BorderRadius.zero,
      );

  Widget _buildClose() => Image.asset(
        AppImagePath.short_close_ad,
        width: 18.w,
        height: 18.w,
      ).onTap(() {
        widget.play();
        _adClosed = true;
        setState(() {});
      });

  @override
  Widget build(BuildContext context) {
    if (ad == null || _adClosed) return const ShortVPPauseWidget();

    return Stack(
      clipBehavior: Clip.none,
      children: [
        _buildAd(),
        Positioned(
          right: -9.w,
          top: -9.w,
          child: _buildClose(),
        )
      ],
    );
  }
}
