import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:soul_app/utils/extension.dart';

import '../../../assets/styles.dart';
import '../../../components/circle_image.dart';
import '../../../components/diolog/loading/loading_view.dart';
import '../../../components/easy_button.dart';
import '../../../components/safe_state.dart';
import '../../../components/text_view.dart';
import '../../../generate/app_image_path.dart';
import '../../../http/service/api_service.dart';
import '../../../model/comment/comment_model.dart';
import '../../../utils/ad_jump.dart';
import '../../../utils/color.dart';
import '../../../utils/utils.dart';
import 'comment_list.dart';
import 'comment_sub_cell.dart';

class CommentCell extends StatefulWidget {
  final CommentModel model;
  final void Function(CommentModel) tap;
  final void Function(CommentModel, CommentModel) tapList;
  final void Function(CommentModel) likeLelvel1;
  final void Function(CommentModel, CommentModel) likeLevel2;
  final CommentsType type;
  final int? videoId;
  final int? dynamicId;

  const CommentCell({
    super.key,
    required this.model,
    this.videoId,
    this.dynamicId,
    required this.type,
    required this.tap,
    required this.tapList,
    required this.likeLelvel1,
    required this.likeLevel2,
  });

  @override
  CommentCellState createState() => CommentCellState();
}

class CommentCellState extends SafeState<CommentCell> {
  CommentModel get model => widget.model;
  bool _isSq(CommentsType type) => type == CommentTypeEnumValue.circle;
  CommentsType get _currentType => widget.type;
  bool get _hasReply =>
      model.replyItems?.isNotEmpty == true || model.replyNum > 0;

  bool get _isOfficail => widget.model.officialComment == true;
  Color get _txtColor =>
      _isOfficail ? COLOR.playerThemColor : Colors.white.withValues(alpha: 0.6);

  String _getListURL(CommentsType type) {
    if (_isSq(type)) return "community/dynamic/commentList";
    return "video/commentList";
  }

  /// 获取二级回复
  Future<void> getSecondCommentList() async {
    List<CommentModel> result = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          try {
            final params = _isSq(_currentType)
                ? {"dynamicId": widget.dynamicId}
                : {"videoId": widget.videoId};
            final items = await httpInstance.get(
              url: _getListURL(widget.type),
              queryMap: {
                ...params,
                "page": 1,
                "pageSize": 100,
                "parentId": model.commentId,
              },
              complete: CommentModel.fromJson,
            );
            if (items == null) return [];
            return items;
          } catch (_) {
            return [];
          }
        });
    if (result.isNotEmpty) {
      model.replyItems = result;
      setState(() {});
    }
  }

  //头像
  Widget _buildLogo() => CircleImage.network(model.logo, size: 36.w);

  ///点击展开和收起
  Widget _buildTapExpandReply() {
    final items = model.replyItems ?? [];
    if (items.isNotEmpty) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: model.replyItems!
            .map((e) => CommentSubCell(
                  model: e,
                  tap: (subItem) {
                    widget.tapList(model, subItem);
                  },
                  likeTap: (e) {
                    widget.likeLevel2(model, e);
                  },
                ))
            .toList(),
      ).marginTop(14.w);
    }
    if (model.replyNum > 0) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(width: 20.w, height: 1.w, color: COLOR.white),
          Text("展开全部的回复", style: kTextStyle(COLOR.white, fontsize: 12.w))
              .marginLeft(5.w),
          Icon(Icons.expand_more, size: 20.w, color: COLOR.white),
        ],
      ).marginOnly(top: 10.w).onOpaqueTap(() {
        getSecondCommentList();
      });
    }
    return const SizedBox.shrink();
  }

  Widget _buildTop() {
    var name = model.creator?.nickName ?? '';
    if (name.isEmpty) name = model.nickName;
    return Row(
      children: [
        Expanded(
          child: TextView(
              text: name,
              color: Colors.white,
              fontSize: 14.w,
              fontWeight: FontWeight.bold),
        ),
        10.horizontalSpace,
        if (!_isOfficail)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextView(
                  text: Utils.numFmt(model.fakeLikes),
                  fontSize: 12.w,
                  color: _white60),
              2.horizontalSpace,
              Image.asset(
                      model.isLike
                          ? AppImagePath.community_like_s
                          : AppImagePath.community_like,
                      width: 18.w)
                  .onTap(() => widget.likeLelvel1(model)),
            ],
          )
      ],
    );
  }

  Color get _white60 => Colors.white.withValues(alpha: 0.6);
  Color get _white10 => Colors.white.withValues(alpha: 0.1);

  ///回复和时间
  Widget buildReplyAndTime() {
    if (_isOfficail) {
      return TextView(
        text: Utils.dateAgo(model.createdAt),
        fontSize: 12.w,
        color: _white60,
      );
    }
    return Row(
      children: [
        EasyButton.child(
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextView(text: "回复", fontSize: 10.w, color: _white60),
              2.horizontalSpace,
              TextView(text: ">", fontSize: 10.w, color: _white60),
            ],
          ),
          width: 55.w,
          height: 26.w,
          borderRadius: BorderRadius.circular(13.w),
          backgroundColor: _white10,
        ),
        5.horizontalSpace,
        TextView(
          text: Utils.dateAgo(model.createdAt),
          fontSize: 12.w,
          color: _white60,
        ),
      ],
    );
  }

  _buildCenter() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        3.verticalSpace,
        _buildTop(),
        5.verticalSpace,
        TextView(text: model.content, color: _txtColor),
        5.verticalSpace,
        buildReplyAndTime(),
        if (_hasReply) _buildTapExpandReply(),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLogo(),
        8.horizontalSpace,
        Expanded(child: _buildCenter()),
        8.horizontalSpace,
      ],
    ).onOpaqueTap(() {
      if (_isOfficail) jumpExternalAddress(model.jumpUrl, null);
      widget.tap(model);
    }).paddingBottom(15.w);
  }
}
