import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:soul_app/components/ad/ad.dart';

import '../../../../assets/styles.dart';
import '../../../../components/easy_button.dart';
import '../../../../components/image_view.dart';
import '../../../../utils/ad_jump.dart';
import '../../../../utils/color.dart';
import '../../../../utils/extension.dart';
import 'short_v_p_ad_count_down_cell.dart';

class ShortVPAdCell extends StatelessWidget {
  final AdInfoModel ad;
  final int countDownSeconds;
  final double? topHeight;
  final VoidCallback? onCoundDownEnd;
  const ShortVPAdCell(
    this.ad, {
    super.key,
    required this.countDownSeconds,
    this.topHeight,
    this.onCoundDownEnd,
  });

  Widget _buildAdFlag() => Container(
        decoration: BoxDecoration(
            color: COLOR.black.withValues(alpha: 0.5),
            borderRadius: Styles.borderRadius.all(3.w)),
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 3.w),
        child: Text(
          '广告',
          style: TextStyle(
            color: COLOR.white,
            fontSize: 13.w,
          ),
        ),
      );

  Widget _buildDesc() => ad.adDescription?.isNotEmpty == true
      ? Text(
          ad.adDescription ?? '',
          style: TextStyle(
            color: COLOR.white,
            fontWeight: FontWeight.w500,
            fontSize: 14.w,
          ),
        )
      : const SizedBox.shrink();

  Widget _buildBtn() => EasyButton.child(
        Text(
          ad.adName ?? '',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: COLOR.white,
            fontSize: 14.w,
            fontWeight: FontWeight.w500,
          ),
        ),
        width: 216.w,
        height: 36.w,
        backgroundColor: COLOR.themColor,
        borderRadius: Styles.borderRadius.all(18.w),
      );

  Widget _buildUILayer() => Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Spacer(),
              ShortVPAdCountDownCell(
                countDownSeconds,
                onCountDownEnd: onCoundDownEnd,
              ),
            ],
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 7.w,
            children: [
              IntrinsicWidth(child: _buildAdFlag()),
              if (ad.adDescription?.isNotEmpty == true) _buildDesc(),
              _buildBtn(),
            ],
          ),
        ],
      ).marginTop((topHeight ?? 0));

  @override
  Widget build(BuildContext context) => Stack(
        children: [
          ImageView(
            src: ad.adImage ?? '',
            width: double.infinity,
            height: double.infinity,
          ),
          Positioned.fill(
            // bottom: 0,
            child: _buildUILayer()
                .marginOnly(left: 14.w, right: 14.w, bottom: 15.w),
          )
        ],
      ).onOpaqueTap(() => kAdInfoJump(ad));
}
