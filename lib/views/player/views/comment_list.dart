/*
 * @Author: wangdazhuang
 * @Date: 2024-08-28 19:50:08
 * @LastEditTime: 2025-06-18 09:17:00
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /soul_app/lib/views/player/views/comment_list.dart
 */

import 'dart:math';

import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:soul_app/components/ad/ad.dart';
import 'package:soul_app/components/image_view.dart';
import 'package:soul_app/utils/extension.dart';

import '../../../assets/styles.dart';
import '../../../components/app_bg_view.dart';
import '../../../components/diolog/loading/loading_view.dart';
import '../../../components/easy_button.dart';
import '../../../components/no_more/no_data.dart';
import '../../../components/safe_state.dart';
import '../../../components/text_view.dart';
import '../../../generate/app_image_path.dart';
import '../../../http/api/api.dart';
import '../../../http/service/api_service.dart';
import '../../../model/comment/comment_model.dart';
import '../../../utils/ad_jump.dart';
import '../../../utils/color.dart';
import '../../../utils/enum.dart';
import 'comment_cell.dart';

typedef CommentsType = int;

abstract class CommentTypeEnumValue {
  //播放器
  static const CommentsType player = 1;
  //短视频
  static const CommentsType short = 2;
  //帖子评论
  static const CommentsType circle = 3;
}

class PlayCommentList extends StatefulWidget {
  final int? videoId;
  final int? dynamicId;
  final CommentsType type;
// 针对短视频
  final int? commentCount;
  const PlayCommentList({
    super.key,
    this.videoId,
    this.commentCount,
    required this.type,
    this.dynamicId,
  });

  @override
  PlayerCommentsState createState() => PlayerCommentsState();
}

class PlayerCommentsState extends SafeState<PlayCommentList> {
  int _page = 1;
  final _pageSize = 100;
  List<CommentModel> _dataList = [];
  final refreshController = EasyRefreshController();
  CommentModel? selectedItem;
  CommentModel? topModel;
  final controller = TextEditingController();
  final node = FocusNode();

  /// 刷新
  Future<IndicatorResult> onRefreshComments() async {
    _page = 1;
    final params = widget.type == CommentTypeEnumValue.circle
        ? {"dynamicId": widget.dynamicId}
        : {"videoId": widget.videoId ?? 0};
    try {
      List<CommentModel>? result = await httpInstance.get(
        url: widget.type == CommentTypeEnumValue.circle
            ? "community/dynamic/commentList"
            : "video/commentList",
        queryMap: {
          "page": _page,
          "pageSize": _pageSize,
          ...params,
        },
        complete: CommentModel.fromJson,
      );
      if (result == null) return IndicatorResult.fail;
      _dataList = result;
      //间隔插入广告
      _insertRandomwAd(result: result);
      setState(() {});
      if (result.isEmpty) return IndicatorResult.none;
      return IndicatorResult.success;
    } catch (_) {
      return IndicatorResult.fail;
    }
  }

  ///间隔
  void _insertRandomwAd({required List<CommentModel> result}) {
    final ads = adHelper.getAdLoadInOrder(widget.type == CommentTypeEnumValue.circle ? AdApiType.COMMENT_TEXT :AdApiType.VIDEO_COMMENT_TEXT);
    if (result.isNotEmpty && ads.isNotEmpty) {
      result.insertAll(
          0, ads.take(3).map((e) => CommentModel.fromAd(e)));
      }
  }

  // 上拉加载更多
  Future<IndicatorResult> onLoadComments() async {
    try {
      _page = _page + 1;
      final params = widget.type == CommentTypeEnumValue.circle
          ? {"dynamicId": widget.dynamicId}
          : {"videoId": widget.videoId ?? 0};
      List<CommentModel>? result = await httpInstance.get(
        url: widget.type == CommentTypeEnumValue.circle
            ? "community/dynamic/commentList"
            : "video/commentList",
        queryMap: {
          ...params,
          "page": _page,
          "pageSize": _pageSize,
        },
        complete: CommentModel.fromJson,
      );
      if (result == null) return IndicatorResult.fail;
      if (result.isEmpty) return IndicatorResult.noMore;
      _dataList.addAll(result);
      //间隔插入广告
      _insertRandomwAd(result: result);
      setState(() {});
      return IndicatorResult.success;
    } catch (_) {
      return IndicatorResult.fail;
    }
  }

  int get videoId => widget.videoId ?? 0;
  int get dynamicId => widget.dynamicId ?? 0;
  bool get isSq => widget.type == CommentTypeEnumValue.circle;

  /// 添加评论
  Future<void> addComments(String content) async {
    final result = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          if (isSq) {
            return await Api.addDynamicComment(
              dynamicId: dynamicId,
              content: content,
              topId: topModel?.commentId ?? null,
              parentId: selectedItem?.commentId ?? null,
            );
          }
          return await Api.addVideoComment(
            videoId: videoId,
            content: content,
            topId: topModel?.commentId ?? null,
            parentId: selectedItem?.commentId ?? null,
          );
        });

    if (result != null) {
      if (topModel != null && selectedItem != null) {
        CommentModel some =
            _dataList.firstWhere((e) => e.commentId == topModel!.commentId);
        some.replyNum += 1;
        some.replyItems?.add(result);
      } else {
        if (_dataList.isEmpty) {
          _dataList.add(result);
        } else {
          _dataList.insert(0, result);
        }
      }
    }
    resetKeyBoard();
  }

  void resetKeyBoard() {
    selectedItem = null;
    topModel = null;
    controller.text = "";
    node.unfocus();
    setState(() {});
  }

  ///点赞评论
  Future<void> likeComment(CommentModel m) async {
    final result = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          ///点赞
          if (isSq) {
            return await Api.toogleDynamicCommentLike(m.commentId,
                like: m.isLike);
          }
          return await Api.likeVideoComment(
              toLike: !m.isLike, commentId: m.commentId);
        });

    if (result == true) {
      ///
      m.isLike = !m.isLike;
      if (m.isLike) {
        m.fakeLikes = m.fakeLikes + 1;
      } else {
        m.fakeLikes = m.fakeLikes - 1;
      }
      setState(() {});
    }
  }

  Widget _buildAd(AdInfoModel ad) {
    return Row(
      children: [
        ImageView(
          src: ad.adImage,
          width: 40.w,
          height: 40.w,
          borderRadius: BorderRadius.circular(40.w / 2),
        ),
        8.horizontalSpace,
        TextView(
          text: ad.adName,
          fontSize: 12.w,
          color: Colors.blue,
        ),
      ],
    ).onOpaqueTap(() {
      kAdjump(ad);
    });
  }


  _buildCommentList() {
    if (_dataList.isEmpty) return const NoData().sliverBox;
    return SliverList.builder(
      itemCount: _dataList.length,
      itemBuilder: (context, index) {
        final model = _dataList[index];
        if (model.isAd) {
          return _buildAd(model.ad!).marginTop(index == 0 ? 10.w : 0).paddingBottom(15.w);
        }
        return CommentCell(
          type: widget.type,
          videoId: widget.videoId,
          dynamicId: widget.dynamicId,
          model: _dataList[index],
          tap: (v) {
            /// 回复
            selectedItem = v;
            topModel = v;
            node.requestFocus();
            setState(() {});
          },
          tapList: (m, m1) {
            //m是顶层 m1是parent
            selectedItem = m1;
            topModel = m;
            setState(() {});
          },
          likeLelvel1: (m) {
            likeComment(m);
          },
          likeLevel2: (m, m1) {
            likeComment(m1);
          },
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();
    onRefreshComments();
  }

  ///添加评论
  void sendAction() {
    if (controller.text.isEmpty) {
      node.unfocus();
      selectedItem = null;
      topModel = null;
      controller.text = "";
      setState(() {});
      return;
    }
    addComments(controller.text);
  }

  _buildShortHeader() {
    final isCircle = widget.type == CommentTypeEnumValue.circle;
    return isCircle
        ? Row(
            children: [
              TextView(
                text: '评论 ${_dataList.length}',
                color: COLOR.white,
                fontSize: 14.w,
              ).marginOnly(left: 14.w),
            ],
          )
        : Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(width: 18.w, height: 18.w),
              Text("全部${widget.commentCount ?? 0}条评论",
                  style: kTextStyle(COLOR.color_333333,
                      fontsize: 16.w, weight: FontWeight.w500)),
              Icon(
                Icons.cancel_rounded,
                size: 18.w,
                color: COLOR.color_666666,
              ).onTap(() {
                Get.back();
              }),
            ],
          ).paddingOnly(left: 14.w, top: 18.w, right: 14.w, bottom: 8.w);
  }

  _buildShortReplyTxt() {
    final isShort = widget.type == CommentTypeEnumValue.short;
    var name = selectedItem?.creator?.nickName ?? '';
    if (name.isEmpty) name = selectedItem?.nickName ?? '';
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
          top: 14.w, bottom: kIsWeb ? 37.w : 14.w, left: 14.w, right: 14.w),
      decoration: BoxDecoration(
          color: isShort ? Colors.white : COLOR.hexColor('#000'),
          border: Border(
              top: BorderSide(
                  color: isShort
                      ? COLOR.hexColor('#eee')
                      : COLOR.hexColor('#1B1B1B')))),
      child: Row(
        children: [
          Expanded(
            child: Container(
                height: 40.w,
                width: 372.w,
                padding: EdgeInsets.symmetric(horizontal: 14.w),
                decoration: BoxDecoration(
                    color: isShort
                        ? COLOR.hexColor("#E9E9E9")
                        : COLOR.hexColor("#222222"),
                    borderRadius: BorderRadius.circular(20.w)),
                child: SizedBox(
                  height: 44.w,
                  width: double.infinity,
                  child: TextField(
                    cursorHeight: 20.w,
                    focusNode: node,
                    controller: controller,
                    textAlignVertical: TextAlignVertical.center,
                    textInputAction: TextInputAction.done,
                    onEditingComplete: () {
                      node.unfocus();
                      sendAction();
                    },
                    style: kTextStyle(isShort ? Colors.black : Colors.white),
                    cursorColor: COLOR.color_999999,
                    decoration: InputDecoration(
                      hintText: selectedItem == null ? "写下你的评论..." : '回复@$name',
                      hintStyle: kTextStyle(COLOR.color_999999, fontsize: 14.w),
                      focusedBorder: InputBorder.none,
                      contentPadding: EdgeInsets.only(bottom: 10.w),
                      border: InputBorder.none,
                      labelStyle: kTextStyle(Colors.black, fontsize: 15.w),
                    ),
                  ),
                ).marginHorizontal(4.w)),
          ),
          10.horizontalSpace,
          AppBgView(
            width: 80.w,
            height: 38.w,
            radius: 19.w,
            backgroundColor: COLOR.color_FF9000,
            text: "发布",
            textColor: COLOR.black,
            textSize: 14.w,
            onTap: () {
              node.unfocus();
              sendAction();
            },
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: EasyRefresh.builder(
            onRefresh: onRefreshComments,
            onLoad: onLoadComments,
            controller: refreshController,
            childBuilder: (context, physics) => CustomScrollView(
              physics: physics,
              slivers: <Widget>[
                _buildCommentList(),
              ],
            ),
          ),
        ),
        _buildShortReplyTxt(),
        15.verticalSpace,
      ],
    );
  }
}
