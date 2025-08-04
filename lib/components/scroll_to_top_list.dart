/*
 * @Author: wdz
 * @Date: 2025-06-16 16:24:41
 * @LastEditTime: 2025-06-18 18:53:31
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /soul_app/lib/components/scroll_to_top_list.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'back_to_top_button.dart';

class ScrollToTopList extends StatefulWidget {
  final Widget child;
  final ScrollController? scrollController;
  final bool showBackToTop;
  final EdgeInsetsGeometry? padding;
  final Color? backgroundColor;

  const ScrollToTopList({
    super.key,
    required this.child,
    this.scrollController,
    this.showBackToTop = true,
    this.padding,
    this.backgroundColor,
  });

  @override
  State<ScrollToTopList> createState() => _ScrollToTopListState();
}

class _ScrollToTopListState extends State<ScrollToTopList> {
  bool _showBackToTop = false;
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = widget.scrollController ?? ScrollController();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    if (widget.scrollController == null) {
      _scrollController.dispose();
    }
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.offset > 300.w) {
      if (!_showBackToTop) {
        setState(() {
          _showBackToTop = true;
        });
      }
    } else {
      if (_showBackToTop) {
        setState(() {
          _showBackToTop = false;
        });
      }
    }
  }

  void _scrollToTop() {
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.backgroundColor,
      body: widget.child,
      floatingActionButton: widget.showBackToTop
          ? BackToTopButton(show: _showBackToTop, onPressed: _scrollToTop)
          : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}
