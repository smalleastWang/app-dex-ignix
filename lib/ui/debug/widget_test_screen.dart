import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/extensions/string_ext.dart';
import 'package:flutter/material.dart';

class WidgetTestScreen extends StatefulWidget {
  const WidgetTestScreen({super.key});

  @override
  State<WidgetTestScreen> createState() => _WidgetTestScreenState();
}

class _WidgetTestScreenState extends State<WidgetTestScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text(
        '文本样式示例',
        style: context.ts.label.sp16.w600.style,
      )),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 自定义颜色和大小
            Text(
              '自定义样式',
              style: context.ts.color(Colors.purple).sp20.bold.height(1.5).style,
            ),
            const SizedBox(height: 16),

            // 演示不同字重
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                '字重 100 - Thin'.toText2(context.ts.label.sp14.w100.style),
                Text('字重 100 - Thin', style: context.ts.label.sp14.w100.style),
                Text('字重 300 - Light', style: context.ts.label.sp14.w300.style),
                Text('字重 400 - Regular', style: context.ts.label.sp14.w400.style),
                Text('字重 500 - Medium', style: context.ts.label.sp14.w500.style),
                Text('字重 600 - SemiBold', style: context.ts.label.sp14.w600.style),
                Text('字重 700 - Bold', style: context.ts.label.sp14.w700.style),
                Text('字重 900 - Black', style: context.ts.label.sp14.w900.style),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
