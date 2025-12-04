import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ignix/core/constants.dart';
import 'package:ignix/core/di/ui/build_context_service.dart';
import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/local_storage/preference_helper.dart';
import 'package:ignix/generated/colors.gen.dart';
import 'package:ignix/ui/common/bloc/toast/message.dart';
import 'package:ignix/ui/common/shared/ui_bottom_sheet.dart';
import 'package:ignix/ui/common/shared/ui_list_item.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:ignix/ui/debug/bloc/proxy_talker_bloc.dart';
import 'package:ignix/ui/debug/bloc/proxy_talker_event.dart';
import 'package:ignix/ui/debug/bloc/proxy_talker_state.dart';
import 'package:ignix/ui/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:toastification/toastification.dart';

class TalkerFloatingButton extends StatefulWidget {
  final double? posX;
  final double? posY;
  final IconData? icon;
  const TalkerFloatingButton({super.key, this.posX, this.posY, this.icon});

  @override
  State<TalkerFloatingButton> createState() => _TalkerFloatingButtonState();
}

class _TalkerFloatingButtonState extends State<TalkerFloatingButton> {

  double posX = 40;
  double posY = 160;

  @override
  void initState() {
    super.initState();
    if (widget.posX != null) {
      posX = widget.posX!;
    }
    if (widget.posY != null) {
      posY = widget.posY!;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: posX.w,
      top: posY.w,
      child: GestureDetector(
        onPanUpdate: (details) {
          setState(() {
            posX -= details.delta.dx;
            posY += details.delta.dy;
          });
        },
        onTap: handleDebug,
        child: Container(
          width: 30.w,
          height: 30.w,
          alignment: Alignment.center,
          decoration: BoxDecoration(color: ColorName.red, shape: BoxShape.circle),
          child: Icon(widget.icon ?? Icons.bug_report, color: Colors.white, size: 26.w),
        ),
      ),
    );
  }

  handleDebug() {
    UiBottomSheet.showBottomSheet(
      context: BuildContextService.navigatorKey.currentContext!,
      title: '调试',
      child: TalkerBottomSheetWidget(),
      fixedHeight: 220.h,
    );
  }
}

class TalkerBottomSheetWidget extends StatefulWidget {
  const TalkerBottomSheetWidget({super.key});

  @override
  State<TalkerBottomSheetWidget> createState() => _TalkerBottomSheetWidgetState();
}

class _TalkerBottomSheetWidgetState extends State<TalkerBottomSheetWidget> {

  final PreferenceHelper _helper = getIt<PreferenceHelper>();

  final TextEditingController _proxyController = TextEditingController(text:  '127.0.0.1:9090');

  bool isEnabled = false;

  @override
  void initState() {
    super.initState();
    init();
  }
  // 从本地读取并赋值
  init() async {
    String currentProxy = (await _helper.get(PreferenceKeys.proxyUrl)) ?? '';
    bool isEnabledLocal = await _helper.getBool(PreferenceKeys.isUseProxy) ?? false;
    if (currentProxy.isNotEmpty) {
      _proxyController.text = currentProxy;
    }
    setState(() {
      isEnabled = isEnabledLocal;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: TextField(
                autofocus: true,
                controller: _proxyController,
                // keyboardType: TextInputType.emailAddress,
                style: UiText.textStyle(context.colorScheme.onPrimary, 12.sp, fontWeight: FontWeight.w500),
                decoration: InputDecoration(
                  filled: true,
                  isDense: true,
                  fillColor: context.colorScheme.secondary,
                  contentPadding: EdgeInsets.all(12.w),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.w),
                    borderSide: BorderSide(color: context.colorScheme.secondary, width: 1.w),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.w),
                    borderSide: BorderSide(color: context.colorScheme.primary, width: 1.w),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.w),
                    borderSide: BorderSide(color: context.colorScheme.secondary, width: 1.w),
                  ),
                
                ),
              ),
            ),
            UiSizeBox.gapHorizontal(20.w),
            Switch(
              value: isEnabled,
              onChanged: (value) {
                if (value && _proxyController.text.isEmpty) {
                  toastification.show(context: context, title: Text('请输入代理地址'));
                  return;
                }
                _helper.set(PreferenceKeys.proxyUrl, _proxyController.text);
                _helper.set(PreferenceKeys.isUseProxy, value);
                toastification.show(context: context, title: Text('设置成功！重启APP生效'));
                Navigator.of(context).pop();
              },
            ),
          ],
        ),
        UiSizeBox.gapVertical(10.h),
        UiListItem.listItem(
          context,
          title: 'Talker 调试',
          height: 40.w,
          onTap: () {
            TalkerScreenRoute().push(BuildContextService.navigatorKey.currentContext!);
            Navigator.of(context).pop();
          },
        )
      ],
    );
  }
}
