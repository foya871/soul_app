import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:soul_app/routes/routes.dart';
import '../../../components/no_more/no_data.dart';
import '../../../generate/app_image_path.dart';
import '../../../model/tag/tags_model.dart';
import '../../../model/tag/tags_top_model.dart';
import '../../../utils/color.dart';
import '../../../utils/logger.dart';
import '../../shi_pin/common/base/shi_pin_tag_top_cell.dart';
import '../controllers/all_tags_page_controller.dart';

class AllTagsPage extends GetView<AllTagsPageController> {
  // GlobalKey 的 Map 放在这里是正确的，它不应该每次 build 都重新创建
  final Map<int, GlobalKey> _keys = {};
  final ScrollController _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('全部标签')),
      body: Column(
        children: [
          Obx(() {
            List<ClassifyItem> topClassifies =
                controller.tagsTopFutureList.value;

            // 重要的修改：在这里填充 _keys，确保在数据可用时才进行
            // 并且因为这在 Obx 内部，当 topClassifies 变化时，这里会被重新执行
            topClassifies.forEach((classify) {
              if (classify.classifyTopId != null &&
                  !_keys.containsKey(classify.classifyTopId)) {
                _keys[classify.classifyTopId!] = GlobalKey();
              }
            });

            if (topClassifies.isEmpty) {
              return Container(); // 数据为空时显示空容器
            }

            return Container(
              height: 44.h,
              color: Theme.of(context).appBarTheme.backgroundColor,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: topClassifies.length,
                itemBuilder: (context, index) {
                  final classify = topClassifies[index];
                  final bool isActive = controller.selectedIndex.value == index;

                  return GestureDetector(
                      onTap: () {
                        // 确保 GlobalKey 已经初始化
                        if (classify.classifyTopId != null &&
                            _keys.containsKey(classify.classifyTopId)) {
                          Scrollable.ensureVisible(
                            _keys[classify.classifyTopId!]!.currentContext!,
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                            alignment: 0.0,
                          );
                          // 更新选中状态
                          controller.selectedIndex.value = index;
                        } else {
                          // 如果 key 仍然不存在，可能是数据还没完全加载，可以打印日志调试
                          logger.d(
                              'Error: GlobalKey for ${classify.classifyTopTitle} (ID: ${classify.classifyTopId}) not found.');
                        }
                      },
                      child: Obx(
                            () => Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: Center(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  classify.classifyTopTitle ?? "",
                                  style: TextStyle(
                                    color: controller.selectedIndex.value ==
                                        index
                                        ? COLOR.color_FF9000
                                        : COLOR.white.withValues(alpha: 0.5),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                if (controller.selectedIndex.value == index)
                                  Padding(
                                    padding: EdgeInsets.only(left: 4.w),
                                    child: Image.asset(
                                      AppImagePath.icon_tag_down,
                                      width: 12.w,
                                      height: 10.w,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ));
                },
              ),
            );
          }),
          Expanded(
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Obx(() {
                List<ClassifyItem> topClassifies =
                    controller.tagsTopFutureList.value;
                if (topClassifies.isEmpty) {
                  return NoData();
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: List.generate(topClassifies.length, (index) {
                    final section = topClassifies[index];
                    // 在这里为每个分类的 Column 关联 GlobalKey
                    return Column(
                      key: _keys[
                      section.classifyTopId], // 确保这里使用的 key 已经在上方 Obx 中被填充
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: 14.w, vertical: 8),
                          child: Row(
                            children: [
                              SizedBox(width: 5.w),
                              Text(
                                '${section.classifyTopTitle}',
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                ),
                              )
                            ],
                          ),
                        ),
                        _buildTags(section),
                        if (index < topClassifies.length - 1) 15.verticalSpace,
                      ],
                    );
                  }),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTags(ClassifyItem selectedClassify) {
    final tags = selectedClassify.tagsBases;
    if (tags == null || tags.isEmpty) {
      return Container();
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 10.w,
        crossAxisSpacing: 10.w,
        childAspectRatio: 2,
      ),
      itemCount: tags.length,
      itemBuilder: (context, index) {
        final tag = tags[index];
        return ShiPinTagTopCell(
          tag,
          onTap: () {
            Get.toTagVideos(
              TagsModel.fromJson(
                  {'tagsTitle': tag.tagsTitle, 'tagsId': tag.tagsId}),
              short: controller.classify.isShort,
            );
          },
          selectedId: -1,
        );
      },
    );
  }
}
