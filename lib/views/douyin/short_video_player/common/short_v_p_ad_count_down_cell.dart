import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../assets/styles.dart';
import '../../../../components/safe_state.dart';
import '../../../../utils/color.dart';

class ShortVPAdCountDownCell extends StatefulWidget {
  final int seconds;
  final VoidCallback? onCountDownStart;
  final VoidCallback? onCountDownEnd;
  const ShortVPAdCountDownCell(
    this.seconds, {
    super.key,
    this.onCountDownStart,
    this.onCountDownEnd,
  });
  @override
  State<ShortVPAdCountDownCell> createState() => _State();
}

class _State extends SafeState<ShortVPAdCountDownCell> {
  late final Timer _timer;
  late int _seconds;

  @override
  void initState() {
    super.initState();
    _seconds = widget.seconds;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        _seconds--;
        if (_seconds == 0) {
          Future.delayed(Duration.zero, widget.onCountDownEnd?.call);
          _timer.cancel();
        }
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => _seconds > 0
      ? Container(
          decoration: BoxDecoration(
            color: COLOR.black.withValues(alpha: 0.5),
            borderRadius: Styles.borderRadius.all(18.w),
          ),
          alignment: Alignment.center,
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.w),
          child: Text(
            '${_seconds}S结束',
            style: TextStyle(fontSize: 12.w),
          ),
        )
      : const SizedBox.shrink();
}
