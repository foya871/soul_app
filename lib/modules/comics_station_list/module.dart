import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:soul_app/components/comics_cell/comics_cell.dart';
import 'package:soul_app/components/equal_width_wrap/equal_width_wrap.dart';
import 'package:soul_app/components/no_more/no_data.dart';
import 'package:soul_app/components/no_more/no_more.dart';
import 'package:soul_app/model/comics/comics_station_model/comics_station_model.dart';
import 'package:soul_app/routes/routes.dart';

import 'controller.dart';

class ComicsStationListModule
    extends GetView<ComicsStationListModuleController> {
  const ComicsStationListModule({super.key});
  @override
  Widget build(BuildContext context) {
    return PagedListView.separated(
      pagingController: controller.pagingController,
      shrinkWrap: true,
      builderDelegate: PagedChildBuilderDelegate<ComicsStationModel>(
        itemBuilder: (context, item, index) => Padding(
          padding: EdgeInsets.symmetric(horizontal: 14.w),
          child: Column(
            spacing: 14.w,
            children: [
              Row(
                children: [
                  Expanded(
                      child: Text(
                    item.stationName ?? "",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  )),
                  GestureDetector(
                    onTap: () {
                      // Get.toNamed(Routes.comicsStationDetail, arguments: item);
                      Get.toComicsListByStation(
                          item.stationId ?? 0, item.stationName ?? "");
                    },
                    child: Row(
                      children: [
                        Text(
                          "更多",
                          style: TextStyle(
                              fontSize: 13.sp,
                              color: Colors.white.withValues(alpha: 0.6)),
                        ),
                        Icon(
                          Icons.arrow_forward_ios,
                          color: Colors.white.withValues(alpha: 0.6),
                          size: 18.w,
                        )
                      ],
                    ),
                  )
                ],
              ),
              EqualWidthWrap(
                count: 3,
                spacing: 10,
                runSpacing: 10,
                padding: EdgeInsets.zero,
                children: item.comicsBaseList
                        ?.map((e) => ComicsCell(
                              comicsTitle: e.comicsTitle ?? "",
                              coverImg: e.coverImg ?? "",
                              comicsId: e.comicsId ?? 0,
                            ))
                        .toList() ??
                    [],
              )
            ],
          ),
        ),
        noItemsFoundIndicatorBuilder: (context) => const NoData(),
        noMoreItemsIndicatorBuilder: (context) => const NoMore(),
      ),
      separatorBuilder: (context, index) => const SizedBox(height: 10),
    );
  }
}
