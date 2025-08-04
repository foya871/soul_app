import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soul_app/components/ad/ad.dart';
import 'package:soul_app/components/image_view.dart';
import 'package:soul_app/components/text_view.dart';
import 'package:soul_app/http/service/api_service.dart';
import 'package:soul_app/model/advertisements/new_ad_model.dart';
import 'package:soul_app/utils/ad_jump.dart';
import 'package:soul_app/utils/color.dart';
import 'package:soul_app/utils/extension.dart';

class AdTopGridView extends StatelessWidget {
  const AdTopGridView({super.key});



  @override
  Widget build(BuildContext context) {
    final ads = adHelper.getAdLoadInOrder(AdApiType.INSERT_ICON);
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.symmetric(vertical: 10.w),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 5,
        crossAxisSpacing: 4.w,
        mainAxisSpacing: 4.w,
        childAspectRatio: 0.9,
      ),
      itemCount: ads.length,
      itemBuilder: (context, index) {
        return _buildAdItemView(ads[index]);
      },
    );
  }

  _buildAdItemView(AdInfoModel ad) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ImageView(
          src: ad.adImage ?? '',
          width: 54.w,
          height: 54.w,
          fit: BoxFit.fill,
          borderRadius: BorderRadius.circular(27.w),
        ),
        6.verticalSpace,
        TextView(
          text: ad.name ?? '',
          color: COLOR.white,
          fontSize: 10.w,
        ),
      ],
    ).onTap(() => kAdjump(ad));
  }
}
