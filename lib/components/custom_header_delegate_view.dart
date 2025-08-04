import 'package:flutter/widgets.dart';

class CustomHeaderDelegate extends SliverPersistentHeaderDelegate {
  // 必填参数：吸顶内容的 Widget
  final Widget child;

  // 可选参数：最大和最小高度
  final double maxHeight;
  final double minHeight;

  CustomHeaderDelegate({
    required this.child,
    this.maxHeight = 60.0,
    this.minHeight = 60.0,
  });

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return child;
  }

  @override
  double get maxExtent => maxHeight;

  @override
  double get minExtent => minHeight;

  @override
  bool shouldRebuild(covariant CustomHeaderDelegate oldDelegate) {
    return child != oldDelegate.child ||
        maxHeight != oldDelegate.maxHeight ||
        minHeight != oldDelegate.minHeight;
  }
}
