import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:soul_app/components/comics_chapter_cell/comics_chapter_cell.dart';
import 'package:soul_app/generate/app_image_path.dart';
import 'package:soul_app/model/comics/comics_detail_model/chapter_list.dart';
import 'package:soul_app/utils/extension.dart';

class ComicsChapterListBottomSheetWidget extends StatefulWidget {
  const ComicsChapterListBottomSheetWidget(
      {super.key,
      required this.isEnd,
      required this.chapterNewNum,
      required this.chapterList,
      required this.lastReadChapterId,
      required this.comicsId,
      required this.onClose});

  final bool isEnd;
  final int chapterNewNum;
  final List<ChapterList> chapterList;
  final int lastReadChapterId;
  final int comicsId;
  final Future<void> Function() onClose;

  @override
  State<ComicsChapterListBottomSheetWidget> createState() =>
      _ComicsChapterListBottomSheetState();
}

class _ComicsChapterListBottomSheetState
    extends State<ComicsChapterListBottomSheetWidget> {
  bool isReverse = false;

  List<ChapterList> get reverseChapterList =>
      widget.chapterList.reversed.toList();

  void updateIsReverse() {
    setState(() {
      isReverse = !isReverse;
    });
  }

  Widget _handleBottomSheetBuilderHeader() {
    return SizedBox(
      width: 360.w,
      height: 57.w,
      child: Stack(
        children: [
          Center(
            child: Text(
              '全部章节',
              style: TextStyle(
                  fontSize: 18.w,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xff333333)),
            ),
          ),
          Positioned(
              right: 18.w,
              top: 20.w,
              child: Image.asset(
                AppImagePath.comics_ic_close,
                width: 14.w,
                height: 14.w,
              ).onTap(() {
                widget.onClose();
              }))
        ],
      ),
    );
  }

  Widget _buildChangeChapterListSortTextAction(bool toReverse) {
    return GestureDetector(
        onTap: () {
          updateIsReverse();
        },
        child: Text(toReverse ? '倒序' : '正序',
            style: TextStyle(
                color: isReverse == toReverse
                    ? const Color(0xffDD001B)
                    : const Color(0xff333333),
                fontSize: 12.w)));
  }

  Widget _handleBottomSheetBuilderSortAction() {
    return Container(
      height: 29.w,
      margin: EdgeInsets.only(bottom: 12.w),
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      color: const Color(0xfff1f1f1),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            widget.isEnd == true
                ? '已完结/共${widget.chapterNewNum}话'
                : '连载中/更新至${widget.chapterNewNum}话',
            style: TextStyle(color: const Color(0xff333333), fontSize: 12.w),
          ),

          Row(
            children: [
              _buildChangeChapterListSortTextAction(false),
              Padding(
                  padding: EdgeInsets.symmetric(horizontal: 11.w),
                  child: const Text('|')),
              _buildChangeChapterListSortTextAction(true),
            ],
          )
          // })
        ],
      ),
    );
  }

  Widget _handleBottomSheetBuilderChapterList() {
    return SingleChildScrollView(
      padding: EdgeInsets.only(bottom: 100.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        spacing: 10.w,
        children: ((isReverse == true ? reverseChapterList : widget.chapterList)
            .map((chapter) => Padding(
                  padding: EdgeInsets.symmetric(horizontal: 14.w),
                  child: ComicsChapterCell.infoOnTheRight(
                    comicsId: widget.comicsId,
                    title: chapter.chapterTitle ?? '',
                    coverImg: chapter.coverImg ?? '',
                    watchCondition: chapter.watchCondition ?? 0,
                    price: chapter.price ?? 0,
                    chapterId: chapter.chapterId ?? 0,
                    isLastRead: chapter.chapterId == widget.lastReadChapterId,
                    createdAt: chapter.createdAt,
                    jumpBefore: () async {
                      await widget.onClose();
                    },
                  ),
                ))
            .toList()),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
          width: 360.w,
          height: 700.w,
          child: Stack(
            children: [
              Flex(
                direction: Axis.vertical,
                children: [
                  _handleBottomSheetBuilderHeader(),
                  _handleBottomSheetBuilderSortAction(),
                  Expanded(child: _handleBottomSheetBuilderChapterList())
                ],
              )
            ],
          ),
        ),
      ],
    );
  }
}
