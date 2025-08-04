import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:soul_app/components/ad/ad.dart';
import 'package:soul_app/components/ad_banner/insert_ad.dart';
import 'package:soul_app/components/base_page/base_loading_widget.dart';
import 'package:soul_app/components/comics_cell/comics_cell.dart';
import 'package:soul_app/components/comics_chapter_cell/comics_chapter_cell.dart';
import 'package:soul_app/components/equal_width_wrap/equal_width_wrap.dart';
import 'package:soul_app/components/image_view.dart';
import 'package:soul_app/generate/app_image_path.dart';
import 'package:soul_app/utils/color.dart';
import 'package:soul_app/utils/extension.dart';
import 'package:soul_app/utils/utils.dart';
import 'package:soul_app/views/comics_detail/controller.dart';

class ComicsDetailPage extends GetView<ComicsDetailController> {
  ComicsDetailPage({super.key, required this.comicsId})
      : controllerTag = Utils.generateUniqueString(comicsId.toString());

  final int comicsId;

  final String controllerTag;

  @override
  String? get tag => controllerTag;

  // Widget _handleBottomSheetBuilderHeader(BuildContext context) {
  //   return SizedBox(
  //     width: 360.w,
  //     height: 57.w,
  //     child: Stack(
  //       children: [
  //         Center(
  //           child: Text(
  //             '全部章节',
  //             style: TextStyle(
  //                 fontSize: 18.w,
  //                 fontWeight: FontWeight.w600,
  //                 color: COLOR.hexColor('#333333')),
  //           ),
  //         ),
  //         Positioned(
  //             right: 18.w,
  //             top: 20.w,
  //             child: Image.asset(
  //               AppImagePath.comics_ic_close,
  //               width: 14.w,
  //               height: 14.w,
  //             ).onTap(() {
  //               Navigator.pop(context);
  //             }))
  //       ],
  //     ),
  //   );
  // }

  // Widget _buildChangeChapterListSortTextAction(bool toReverse) {
  //   return GestureDetector(
  //       onTap: () {
  //         controller.updateChapterListIsReverse();
  //       },
  //       child: Obx(() => Text(toReverse ? '倒序' : '正序',
  //           style: TextStyle(
  //               color: controller.chapterListIsReverse.value == toReverse
  //                   ? const Color(0xffDD001B)
  //                   : const Color(0xff333333),
  //               fontSize: 12.w))));
  // }

  // Widget _handleBottomSheetBuilderSortAction() {
  //   return Container(
  //     height: 29.w,
  //     margin: EdgeInsets.only(bottom: 12.w),
  //     padding: EdgeInsets.symmetric(horizontal: 14.w),
  //     color: COLOR.hexColor('#f1f1f1'),
  //     child: Row(
  //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //       children: [
  //         Obx(() => Text(
  //               controller.comicsDetail.value.isEnd == true
  //                   ? '已完结/共${controller.comicsDetail.value.chapterNewNum}话'
  //                   : '连载中/更新至${controller.comicsDetail.value.chapterNewNum}话',
  //               style:
  //                   TextStyle(color: const Color(0xff333333), fontSize: 12.w),
  //             )),

  //         Row(
  //           children: [
  //             _buildChangeChapterListSortTextAction(false),
  //             Padding(
  //                 padding: EdgeInsets.symmetric(horizontal: 11.w),
  //                 child: const Text('|')),
  //             _buildChangeChapterListSortTextAction(true),
  //           ],
  //         )
  //         // })
  //       ],
  //     ),
  //   );
  // }

  // Widget _handleBottomSheetBuilderChapterList() {
  //   return SingleChildScrollView(
  //     padding: EdgeInsets.only(bottom: 100.w),
  //     child: Obx(() => Column(
  //           crossAxisAlignment: CrossAxisAlignment.stretch,
  //           mainAxisAlignment: MainAxisAlignment.start,
  //           mainAxisSize: MainAxisSize.min,
  //           spacing: 10.w,
  //           children: ((controller.chapterListIsReverse.value == true
  //                       ? controller.reverseChapterList
  //                       : controller.comicsDetail.value.chapterList)
  //                   ?.map((chapter) => Padding(
  //                         padding: EdgeInsets.symmetric(horizontal: 14.w),
  //                         child: ComicsChapterCell.infoOnTheRight(
  //                           comicsId: comicsId,
  //                           title: chapter.chapterTitle ?? '',
  //                           coverImg: chapter.coverImg ?? '',
  //                           watchCondition: chapter.watchCondition ?? 0,
  //                           price: chapter.price ?? 0,
  //                           chapterId: chapter.chapterId ?? 0,
  //                           isLastRead: chapter.chapterId ==
  //                               controller.comicsDetail.value.lastReadChapterId,
  //                           createdAt: chapter.createdAt,
  //                         ),
  //                       ))
  //                   .toList() ??
  //               []),
  //         )),
  //   );
  // }

  // Widget _handleBottomSheetBuilder(BuildContext context) {
  //   return Stack(
  //     children: [
  //       SizedBox(
  //         width: 360.w,
  //         height: 700.w,
  //         child: Stack(
  //           children: [
  //             Flex(
  //               direction: Axis.vertical,
  //               children: [
  //                 _handleBottomSheetBuilderHeader(context),
  //                 _handleBottomSheetBuilderSortAction(),
  //                 Expanded(child: _handleBottomSheetBuilderChapterList())
  //               ],
  //             )
  //           ],
  //         ),
  //       ),
  //     ],
  //   );
  // }

  // void showComicsChapter() {
  //   controller.scrollController.addListener(() {
  //     if (controller.scrollController.offset < 100.w) {
  //       controller.offset.value = true;
  //     }
  //     if (controller.scrollController.offset >
  //         controller.height.value - 600.w) {
  //       controller.offset.value = false;
  //     }
  //   });

  //   showModalBottomSheet(
  //       context: Get.context!,
  //       isScrollControlled: true,
  //       constraints: BoxConstraints(maxHeight: 800.w),
  //       backgroundColor: Colors.white,
  //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
  //       builder: (BuildContext context) {
  //         return _handleBottomSheetBuilder(context);
  //       });
  // }

  Widget _buildTag() {
    return Obx(() {
      return Wrap(
        spacing: 12.w,
        children: controller.comicsDetail.value.tagList == null
            ? [const SizedBox.shrink()]
            : [
                for (var i = 0;
                    i < controller.comicsDetail.value.tagList!.length;
                    i++)
                  Container(
                    color: COLOR.hexColor(i % 2 == 0 ? '#FFF6D9' : '#FFD9E2'),
                    padding:
                        EdgeInsets.symmetric(horizontal: 6.w, vertical: 1.1),
                    child: Text(
                      '${controller.comicsDetail.value.tagList![i].title}',
                      style: TextStyle(
                          color: COLOR
                              .hexColor(i % 2 == 0 ? '#FFA176' : '#FF7676')),
                    ),
                  )
              ],
      );
    });
  }

  Widget buildHeader() {
    return Stack(
      children: [
        Container(
          width: 360.w,
          color: Colors.white,
          height: kIsWeb
              ? 304.w
              : 304.w + MediaQuery.of(Get.context!).padding.top.w,
          child: Obx(() =>
              ImageView(src: controller.comicsDetail.value.coverImg ?? '')),
        ),
        Positioned(
            bottom: 1.w,
            left: 0,
            child: Container(
              width: 360.w,
              height: 136.w,
              decoration: const BoxDecoration(
                image: DecorationImage(
                    image: AssetImage(AppImagePath.icons_ic_gradient),
                    fit: BoxFit.fill),
              ),
              child: Padding(
                padding: EdgeInsets.only(left: 14.w, top: 58.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Obx(() => Text(
                          '${controller.comicsDetail.value.comicsTitle}',
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: Colors.white, fontSize: 16.w),
                        )),
                    Padding(padding: EdgeInsets.only(top: 7.w)),
                    //标签
                    _buildTag(),
                  ],
                ),
              ),
            )),
        Positioned(
            bottom: -2.w,
            left: 0,
            child: Container(
              width: 360.w,
              // width: double.infinity,
              height: 21.w,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(14.w),
                      topRight: Radius.circular(14.w))),
            )),
      ],
    );
  }

  Widget buildDesc() {
    return Container(
      alignment: Alignment.centerLeft,
      margin: EdgeInsets.symmetric(horizontal: 14.w),
      padding: EdgeInsets.only(bottom: 20.w, top: 2.w),
      decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: COLOR.hexColor('#F0F0F0')))),
      child: Obx(() => Text(
            '${controller.comicsDetail.value.info}',
            style: TextStyle(color: COLOR.hexColor('#333333'), fontSize: 11.w),
          )),
    );
  }

  Widget buildChapter() {
    return Obx(() {
      if (controller.comicsDetail.value.chapterList == null) {
        return const SizedBox.shrink();
      }
      return Column(
        children: [
          Padding(padding: EdgeInsets.only(top: 20.w)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(padding: EdgeInsets.only(left: 14.w)),
              Expanded(
                  child: Text(
                '章节',
                style: TextStyle(
                    color: COLOR.hexColor('#333333'),
                    fontSize: 18.w,
                    fontWeight: FontWeight.w600),
              )),
              GestureDetector(
                onTap: () {
                  controller.showComicsChapterListBottomSheet(
                      controller.comicsDetail.value.lastReadChapterId ?? 0);
                },
                child: Row(
                  children: [
                    Obx(() => Text(
                          controller.comicsDetail.value.isEnd == true
                              ? '已完结'
                              : '更新至${controller.comicsDetail.value.chapterNewNum}话',
                          style: TextStyle(
                              color: COLOR.hexColor('#999999'), fontSize: 12.w),
                        )),
                    Padding(padding: EdgeInsets.only(left: 8.w)),
                    Image.asset(
                      AppImagePath.comics_ic_more,
                      width: 7.w,
                    )
                  ],
                ),
              ),
              Padding(padding: EdgeInsets.only(right: 14.w))
            ],
          )
        ],
      );
    });
  }

  Widget buildRecComics() {
    return Obx(() => EqualWidthWrap(
        count: 3,
        runSpacing: 10.w,
        children: controller.recComics
            .map((e) => ComicsCell(
                comicsTitle: e.comicsTitle ?? '',
                coverImg: e.coverImg ?? '',
                comicsId: e.comicsId ?? 0,
                isWhiteTitle: false))
            .toList()));
    // return Obx(() => SliverPadding(
    //     padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.w),
    //     sliver: SliverGrid.builder(
    //         itemCount: controller.recComics.length,
    //         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    //             crossAxisCount: 3,
    //             crossAxisSpacing: 5.w,
    //             mainAxisSpacing: 12.w,
    //             childAspectRatio: 119 / 188),
    //         itemBuilder: (BuildContext context, int index) {
    //           final comics = controller.recComics[index];
    //           return ComicsCell(
    //             comicsTitle: comics.comicsTitle ?? '',
    //             coverImg: comics.coverImg ?? '',
    //             comicsId: comics.comicsId ?? 0,
    //           );
    //         })));
  }

  Widget buildContent() {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Flex(
        direction: Axis.vertical,
        children: [
          Expanded(
              child: CustomScrollView(
            controller: controller.scrollController1,
            slivers: [
              SliverAppBar(
                floating: false,
                snap: false,
                pinned: true,
                expandedHeight: 304.w,
                title: ValueListenableBuilder(
                    valueListenable: controller.showTitle,
                    builder: (context, value, child) {
                      return value
                          ? Obx(() => Text(
                              '${controller.comicsDetail.value.comicsTitle}'))
                          : const SizedBox.shrink();
                    }),
                flexibleSpace: FlexibleSpaceBar(
                  centerTitle: true,
                  collapseMode: CollapseMode.pin,
                  background: buildHeader(),
                ),
              ),
              SliverToBoxAdapter(
                child: buildDesc(),
              ),
              SliverToBoxAdapter(
                child: buildChapter(),
              ),
              SliverToBoxAdapter(
                child: SizedBox(
                  width: double.infinity,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding:
                        EdgeInsets.only(left: 14.w, top: 12.w, right: 14.w),
                    child: Obx(() => Row(
                          spacing: 8.w,
                          children: controller.comicsDetail.value.chapterList
                                  ?.map((chapter) => ComicsChapterCell(
                                        comicsId: comicsId,
                                        title: chapter.chapterTitle ?? '',
                                        coverImg: chapter.coverImg ?? '',
                                        watchCondition:
                                            chapter.watchCondition ?? 0,
                                        price: chapter.price ?? 0,
                                        chapterId: chapter.chapterId ?? 0,
                                        isLastRead: chapter.chapterId ==
                                            controller.comicsDetail.value
                                                .lastReadChapterId,
                                        createdAt: chapter.createdAt,
                                      ))
                                  .toList() ??
                              [],
                        )),
                  ),
                ),
                // child: Container(
                //   margin: EdgeInsets.only(top: 12.w),
                //   child: Obx(() => ListView.builder(
                //       padding: EdgeInsets.only(left: 14.w),
                //       shrinkWrap: true,
                //       scrollDirection: Axis.horizontal,
                //       itemCount:
                //           controller.comicsDetail.value.chapterList?.length ??
                //               0,
                //       itemBuilder: (BuildContext context, int index) {
                //         final chapter =
                //             controller.comicsDetail.value.chapterList![index];
                //         return ComicsChapterCell(
                //           title: chapter.chapterTitle ?? '',
                //           coverImg: chapter.coverImg ?? '',
                //           watchCondition: chapter.watchCondition ?? 0,
                //           price: chapter.price ?? 0,
                //           chapterId: chapter.chapterId ?? 0,
                //           isLastRead: chapter.chapterId ==
                //               controller.comicsDetail.value.lastReadChapterId,
                //           createdAt: chapter.createdAt,
                //         );
                //       })),
                // ),
                // Navigator.push(
                //     context,
                //     MaterialPageRoute(
                //         builder: (context) => ComicsChapter(
                //             chapterId: comicsInfo
                //                 .chapterList![index].chapterId!,
                //             chapters: comicsInfo.chapterList!,
                //             comicsInfo: comicsInfo,
                //             callBack: (v) {
                //               isInBook.value = v;
                //               comicsInfo.isBooking = v;
                //             })));
              ),
              SliverToBoxAdapter(
                child: Container(
                  margin: EdgeInsets.only(left: 14.w, right: 14.w, top: 20.w),
                  child: InsertAd(
                    adress: AdApiType.INSERT_IMAGE,
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.only(left: 14.w, top: 20.w),
                  child: Text(
                    '同类作品推荐',
                    style: TextStyle(
                        color: COLOR.hexColor('#333333'),
                        fontSize: 18.w,
                        fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.w),
                  child: buildRecComics(),
                ),
              )
            ],
          )),
          Container(
            height: 87.w,
            width: double.infinity,
            alignment: Alignment.center,
            padding: EdgeInsets.only(
                bottom: kIsWeb ? 34 : 0, right: 28.w, left: 28.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 10.w,
              children: [
                Row(
                  spacing: 5.w,
                  children: [
                    Obx(() => Image.asset(
                          controller.comicsDetail.value.isLike == true
                              ? AppImagePath.comics_ic_like_1
                              : AppImagePath.comics_ic_like_0,
                          width: 21.w,
                          height: 18.w,
                        )),
                    Text(
                      '喜欢',
                      style: TextStyle(
                          color: const Color(0xff333333), fontSize: 16.w),
                    ),
                  ],
                ).onTap(() {
                  controller.bookSubmit();
                }),
                Expanded(
                  child: ElevatedButton(
                      onPressed: () {
                        controller.startRead();
                      },
                      style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xffF52443)),
                      child: Obx(() => Text(
                            controller.comicsDetail.value.lastReadChapterId != 0
                                ? '续看'
                                : '开始阅读',
                            style:
                                TextStyle(color: Colors.white, fontSize: 16.w),
                          ))),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() => controller.comicsDetail.value.comicsId == null
        ? const BaseLoadingWidget()
        : buildContent());
  }
}
