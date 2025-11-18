import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/extensions/string_ext.dart';
import 'package:ignix/core/utils/number_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NumberSeekBarWidget extends StatelessWidget {
  final int min;
  final int max;
  final double value;
  final ValueChanged<double> onChange;

  const NumberSeekBarWidget({
    super.key,
    required this.min,
    required this.max,
    required this.value,
    required this.onChange,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                activeTrackColor: context.themeColors.bgTradeSeekBar,
                inactiveTrackColor: context.themeColors.bgTradeSeekBar,
                thumbColor: context.themeColors.tradeSeekBarPoint,
                trackHeight: 4.w,
                padding: EdgeInsets.zero,
                thumbSize: WidgetStateProperty.all(Size(12.w, 12.w)),
              ),
              child: Slider(
                min: min.toDouble(),
                max: max.toDouble(),
                divisions: NumberUtils.isZero(max.toString()) ? 1 : max,
                value: value,
                onChanged: (newValue) {
                  onChange(newValue.roundToDouble());
                },
              ),
            ),
            Positioned.fill(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [0, 0.25, 0.5, 0.75, 1.0].map((percent) {
                    return Container(
                      width: 2.w,
                      height: 2.w,
                      decoration: BoxDecoration(color: context.themeColors.tradeSeekBarPoint, shape: BoxShape.circle),
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(
              5,
              (index) {
                int number = (index * 25);
                return Transform.translate(
                  offset: Offset((index == 0 || index == 4) ? 0 : index * 4.w, 0),
                  child:
                      '$number%'.toText(context.themeColors.tradeSeekBarPointText, 12.sp, fontWeight: FontWeight.w400),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
