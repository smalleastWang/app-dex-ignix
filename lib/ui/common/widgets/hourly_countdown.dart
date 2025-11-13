import 'dart:async';

import 'package:iginx/core/extensions/string_ext.dart';
import 'package:iginx/generated/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HourlyCountdown extends StatefulWidget {
  final Color? color;
  final double? fontSize;
  final FontWeight? fontWeight;

  const HourlyCountdown({
    super.key,
    this.color,
    this.fontSize,
    this.fontWeight,
  });

  @override
  State<StatefulWidget> createState() => _HourlyCountdownState();
}

class _HourlyCountdownState extends State<HourlyCountdown> {
  late DateTime _endTime;
  late Duration _remainingTime;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _setEndTime();
    _startTimer();
  }

  void _setEndTime() {
    final now = DateTime.now();
    _endTime = DateTime(now.year, now.month, now.day, now.hour + 1);
    _remainingTime = _endTime.difference(now);
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        final now = DateTime.now();
        _remainingTime = _endTime.difference(now);

        if (_remainingTime.isNegative) {
          _setEndTime();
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
  Widget build(BuildContext context) {
    return _formatDuration(_remainingTime).toText(
      widget.color ?? ColorName.white,
      widget.fontSize ?? 12.sp,
      fontWeight: widget.fontWeight ?? FontWeight.w400,
    );
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final hours = twoDigits(duration.inHours);
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return '$hours:$minutes:$seconds';
  }
}
