import 'package:flutter/material.dart';

class EqualWidthWrap extends StatelessWidget {
  final int count; // 每行显示的数量
  final List<Widget> children; // 子组件列表
  final double spacing; // 水平间距
  final double runSpacing; // 垂直间距
  final EdgeInsets padding; // 整体内边距

  const EqualWidthWrap({
    super.key,
    required this.count,
    required this.children,
    this.spacing = 0,
    this.runSpacing = 0,
    this.padding = EdgeInsets.zero,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // 计算每个子项的宽度
        // 总宽度 = 容器宽度 - 水平内边距 - (count-1) * spacing
        final totalWidth = constraints.maxWidth -
            padding.left -
            padding.right -
            (count - 1) * spacing;
        final itemWidth = totalWidth / count;

        return Padding(
          padding: padding,
          child: Wrap(
            spacing: spacing,
            runSpacing: runSpacing,
            alignment: WrapAlignment.start,
            runAlignment: WrapAlignment.start,
            children: children.map((child) {
              return SizedBox(
                width: itemWidth,
                child: child,
              );
            }).toList(),
          ),
        );
      },
    );
  }
}
