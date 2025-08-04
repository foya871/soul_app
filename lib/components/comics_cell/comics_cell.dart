import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:soul_app/components/image_view.dart';
import 'package:soul_app/routes/routes.dart';

class ComicsCell extends StatelessWidget {
  final String comicsTitle;
  final String coverImg;
  final int comicsId;
  final bool isWhiteTitle;

  const ComicsCell(
      {super.key,
      required this.comicsTitle,
      required this.coverImg,
      required this.comicsId,
      this.isWhiteTitle = true});

  // const ComicsCell.whiteTitle(
  //     {super.key,
  //     required this.comicsTitle,
  //     required this.coverImg,
  //     required this.comicsId,
  //     this.isWhiteTitle = true});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.toComicsDetailByComicsId(comicsId);
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.max,
        spacing: 8.w,
        children: [
          Container(
            decoration: BoxDecoration(
              border: Border.all(
                color: const Color(0xff979797),
                width: 1,
              ),
              borderRadius: BorderRadius.circular(6.w),
            ),
            child: AspectRatio(
              aspectRatio: 106 / 157,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6.w),
                child: ImageView(src: coverImg),
              ),
            ),
          ),
          Text(
            comicsTitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12.w,
              color: isWhiteTitle ? Colors.white : Colors.black,
            ),
          )
        ],
      ),
    );
  }
}
