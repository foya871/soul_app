import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../../components/safe_state.dart';

class ToggleableScrollPagingController<PageKeyType, ItemType>
    extends PagingController<PageKeyType, ItemType> {
  _State<PageKeyType, ItemType>? _state;

  ToggleableScrollPagingController({
    required super.firstPageKey,
    super.invisibleItemsThreshold,
  });
  void disableScroll() => _state?._enableScroll(false);
  void enableScroll() => _state?._enableScroll(true);
}

class ToggleableScrollPagedPageView<PageKeyType, ItemType>
    extends StatefulWidget {
  final ToggleableScrollPagingController<PageKeyType, ItemType>
      pagingController;
  final PagedChildBuilderDelegate<ItemType> builderDelegate;
  final bool addAutomaticKeepAlives;
  final bool addRepaintBoundaries;
  final bool addSemanticIndexes;
  final bool allowImplicitScrolling;
  final String? restorationId;
  final PageController? pageController;
  final ScrollBehavior? scrollBehavior;
  final Axis scrollDirection;
  final DragStartBehavior dragStartBehavior;
  final Clip clipBehavior;
  final bool reverse;
  final ScrollPhysics? physics;
  final void Function(int)? onPageChanged;
  final bool pageSnapping;
  final bool padEnds;
  final bool shrinkWrapFirstPageIndicators;
  final bool initScrollEnable;

  const ToggleableScrollPagedPageView({
    super.key,
    required this.pagingController,
    required this.builderDelegate,
    this.addAutomaticKeepAlives = true,
    this.addRepaintBoundaries = true,
    this.addSemanticIndexes = true,
    this.allowImplicitScrolling = false,
    this.restorationId,
    this.pageController,
    this.scrollBehavior,
    this.scrollDirection = Axis.horizontal,
    this.dragStartBehavior = DragStartBehavior.start,
    this.clipBehavior = Clip.hardEdge,
    this.reverse = false,
    this.physics,
    this.onPageChanged,
    this.pageSnapping = true,
    this.padEnds = true,
    this.shrinkWrapFirstPageIndicators = false,
    this.initScrollEnable = true,
  });

  @override
  State<ToggleableScrollPagedPageView<PageKeyType, ItemType>> createState() =>
      _State<PageKeyType, ItemType>();
}

class _State<PageKeyType, ItemType>
    extends SafeState<ToggleableScrollPagedPageView<PageKeyType, ItemType>> {
  late bool _scrollEnabled;

  @override
  void initState() {
    super.initState();
    _scrollEnabled = widget.initScrollEnable;
    widget.pagingController._state = this;
  }

  @override
  void dispose() {
    if (widget.pagingController._state == this) {
      widget.pagingController._state = null;
    }
    super.dispose();
  }

  void _enableScroll(bool enable) {
    if (_scrollEnabled == enable) return;
    setState(() {
      _scrollEnabled = enable;
    });
  }

  @override
  Widget build(BuildContext context) => PagedPageView(
        pagingController: widget.pagingController,
        builderDelegate: widget.builderDelegate,
        addAutomaticKeepAlives: widget.addAutomaticKeepAlives,
        addRepaintBoundaries: widget.addRepaintBoundaries,
        addSemanticIndexes: widget.addSemanticIndexes,
        allowImplicitScrolling: widget.allowImplicitScrolling,
        restorationId: widget.restorationId,
        pageController: widget.pageController,
        scrollBehavior: widget.scrollBehavior,
        scrollDirection: widget.scrollDirection,
        dragStartBehavior: widget.dragStartBehavior,
        clipBehavior: widget.clipBehavior,
        reverse: widget.reverse,
        physics: _scrollEnabled
            ? widget.physics
            : const NeverScrollableScrollPhysics(),
        onPageChanged: widget.onPageChanged,
        pageSnapping: widget.pageSnapping,
        padEnds: widget.padEnds,
        shrinkWrapFirstPageIndicators: widget.shrinkWrapFirstPageIndicators,
      );
}
