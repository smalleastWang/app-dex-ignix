import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/generated/colors.gen.dart';
import 'package:ignix/ui/common/shared/ui_bottom_sheet.dart';
import 'package:ignix/ui/debug/bloc/proxy_talker_bloc.dart';
import 'package:ignix/ui/debug/bloc/proxy_talker_event.dart';
import 'package:ignix/ui/debug/bloc/proxy_talker_state.dart';

class ProxyTalkerButton extends StatefulWidget {
  const ProxyTalkerButton({super.key});

  @override
  State<ProxyTalkerButton> createState() => _ProxyTalkerButtonState();
}

class _ProxyTalkerButtonState extends State<ProxyTalkerButton> {

  double posX = 40;
  double posY = 160;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: posX.w,
      top: posY.w,
      child: GestureDetector(
        onPanUpdate: (details) {
          setState(() {
            posX -= details.delta.dx;
            posY += details.delta.dy;
          });
        },
        onTap: () => ProxyTalkerBottomSheet.show(context),
        child: Container(
          width: 30.w,
          height: 30.w,
          alignment: Alignment.center,
          decoration: BoxDecoration(color: ColorName.red, shape: BoxShape.circle),
          child: Icon(Icons.network_ping, color: Colors.white, size: 26.w),
        ),
      ),
    );
  }
}


class ProxyTalkerBottomSheet extends StatefulWidget {
  static void show(BuildContext context) {
    UiBottomSheet.showBottomSheet(
      context: context,
      title: '代理设置',

      child: MultiBlocProvider(
        providers: [
          BlocProvider<ProxyTalkerBloc>(create: (context) => getIt<ProxyTalkerBloc>()..add(ProxyTalkerEvent.initial())),
        ],
        child: ProxyTalkerBottomSheet(),
      ),
      // child: BlocProvider.value(
      //   value: context.read<ProxyTalkerBloc>(),
      //   child: ProxyTalkerBottomSheet(),
      // ),
      maxHeightFactor: 0.55,
    );
  }
  const ProxyTalkerBottomSheet({super.key});


  


  @override
  State<ProxyTalkerBottomSheet> createState() => _ProxyTalkerBottomSheetState();
}

class _ProxyTalkerBottomSheetState extends State<ProxyTalkerBottomSheet> {

  final proxyController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProxyTalkerBloc, ProxyTalkerState>(
      builder: (context, state) {
        return Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: proxyController,
                    decoration: const InputDecoration(hintText: 'http://127.0.0.1:1080'),
                  ),
                ),
                TextButton(
                  onPressed: () {
                  context.read<ProxyTalkerBloc>().add(ProxyTalkerEvent.setProxy(proxyController.text));
                  },
                  child: const Text('设置'),
                )
              ],
            )
          ]
        );
      },
    );
  }
}