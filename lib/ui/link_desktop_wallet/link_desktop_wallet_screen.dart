import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/extensions/double_ext.dart';
import 'package:ignix/core/utils/request_headers_utils.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/ui/common/bloc/auth/auth_bloc.dart';
import 'package:ignix/ui/common/bloc/auth/auth_event.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:ignix/ui/link_desktop_wallet/bloc/link_desktop_wallet_bloc.dart';
import 'package:ignix/ui/link_desktop_wallet/bloc/link_desktop_wallet_event.dart';
import 'package:ignix/ui/link_desktop_wallet/bloc/link_desktop_wallet_state.dart';
import 'package:ignix/ui/login_with_enter_email/login_with_enter_email_screen.dart';
import 'package:ignix/ui/routes/app_routes.dart';
import 'package:ignix/ui/settings/bloc/account_bloc.dart';
import 'package:ignix/ui/settings/bloc/account_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:toastification/toastification.dart';

class LinkDesktopWalletScreen extends StatefulWidget {
  final LoginLocation loginLocation;

  const LinkDesktopWalletScreen({super.key, required this.loginLocation});

  @override
  State<LinkDesktopWalletScreen> createState() => _LinkDesktopWalletScreenState();
}

class _LinkDesktopWalletScreenState extends State<LinkDesktopWalletScreen> with SingleTickerProviderStateMixin {
  MobileScannerController cameraController = MobileScannerController(
    detectionSpeed: DetectionSpeed.noDuplicates, // 避免重复检测
    detectionTimeoutMs: 250, // 检测超时时间
    formats: [BarcodeFormat.qrCode], // 如果只扫二维码可以指定
    returnImage: false, // 不需要返回图像可以设为false提升性能
  );
  final double scanBoxSize = 300.w;
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void dispose() {
    cameraController.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  void initState() {
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
    _animation = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.linear,
    ));
    super.initState();
  }

  void onDetect(BuildContext context, capture) async {
    String? code = capture.barcodes.first.rawValue;
    if (code != null) {
      cameraController.pause();
      if (mounted) {
        context.read<LinkDesktopWalletBloc>().add(LinkDesktopWalletEvent.scan(code: code));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<LinkDesktopWalletBloc>()..add(LinkDesktopWalletEvent.initialize()),
      child: BlocListener<LinkDesktopWalletBloc, LinkDesktopWalletState>(
        listener: (context, state) {
          if (state is Granted) {
          } else if (state is PermanentlyDenied) {
            /// TODO: - 打开设置
            // openAppSettings();
          } else if (state is Denied) {
            /// TODO: -
            // context.pop();
          } else if (state is Failure) {
            toastification.show(
              context: context,
              type: ToastificationType.error,
              style: ToastificationStyle.flatColored,
              title: Text(state.message),
              alignment: Alignment.topCenter,
              autoCloseDuration: const Duration(seconds: 4),
              borderRadius: BorderRadius.circular(12.0),
            );

            Future.delayed(Duration(seconds: 4)).then((value) {
              cameraController.start();
            });
          } else if (state is Scanning) {
          } else if (state is Linking) {
            cameraController.pause();
          } else if (state is Waiting) {
            // toastification.show(
            //   context: context,
            //   type: ToastificationType.success,
            //   style: ToastificationStyle.flatColored,
            //   title: Text("Waiting"),
            //   alignment: Alignment.topCenter,
            //   autoCloseDuration: const Duration(seconds: 4),
            //   borderRadius: BorderRadius.circular(12.0),
            // );
          } else if (state is LoginSuccess) {
            toastification.show(
              context: context,
              type: ToastificationType.success,
              style: ToastificationStyle.flatColored,
              title: Text(context.text.login_successful),
              alignment: Alignment.topCenter,
              autoCloseDuration: const Duration(seconds: 4),
              borderRadius: BorderRadius.circular(12.0),
            );

            context.read<AuthBloc>().add(AuthEvent.login());
            context.read<AccountBloc>().add(AccountEvent.refreshAccountInfo());

            if (widget.loginLocation == LoginLocation.inOther) {
              Navigator.of(context).pop();
            } else {
              MainScreenRoute().go(context);
            }
          }
        },
        child: Scaffold(
          extendBodyBehindAppBar: true,
          appBar: AppBar(
            elevation: 0,
            leading: IconButton(
              icon: Assets.images_icons_ic_back
                  .svg(colorFilter: ColorFilter.mode(context.colorScheme.onPrimary, BlendMode.srcIn)),
              onPressed: () => context.pop(),
            ),
            title: Text(context.text.link_desktop_wallet),
          ),
          body: SafeArea(
            bottom: false,
            child: BlocBuilder<LinkDesktopWalletBloc, LinkDesktopWalletState>(
              builder: (context, state) {
                if (state is Waiting || state is Linking) {
                  return _buildQrCompateView(context, state);
                }
                return _buildQrView(context);
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQrView(BuildContext context) {
    final currentContext = context; // 同步获取
    return Stack(
      children: [
        MobileScanner(
          controller: cameraController,
          overlayBuilder: (BuildContext context, BoxConstraints constraints) {
            return Stack(
              children: [
                Container(color: Colors.transparent),
                ClipPath(
                  clipper: _SquareHoleClipper(
                    holeCenter: Offset((context.screenWidth - scanBoxSize) * 0.5, 140.w),
                    holeSize: Size(scanBoxSize, scanBoxSize),
                  ),
                  child: Container(color: context.themeColors.background.withValues(alpha: 0.3)),
                ),
                Align(
                  alignment: Alignment.topCenter,
                  child: Container(
                    margin: EdgeInsets.only(top: 140.w),
                    width: scanBoxSize,
                    height: scanBoxSize,
                    child: Stack(
                      children: [
                        Assets.images_icons_bg_profile_deposit_qr.svg(
                          width: scanBoxSize,
                          height: scanBoxSize,
                          colorFilter: ColorFilter.mode(context.colorScheme.primary, BlendMode.srcIn),
                        ),
                        AnimatedBuilder(
                          animation: _animation,
                          builder: (context, child) {
                            final double lineTop = _animation.value * (scanBoxSize - 1.w);
                            final double fadeHeight = (scanBoxSize - 1.w) - lineTop;
                            return Stack(
                              children: [
                                Positioned(
                                  top: lineTop,
                                  child: SizedBox(
                                    height: 1.w,
                                    width: scanBoxSize,
                                    child: CustomPaint(
                                      painter: _DashedLinePainter(
                                        color: context.colorScheme.primary,
                                        dashWidth: 42.w,
                                        dashSpace: 24.w,
                                        strokeWidth: 1.w,
                                      ),
                                    ),
                                  ),
                                ),
                                if (fadeHeight > 0)
                                  Positioned(
                                    top: lineTop,
                                    child: Container(
                                      height: fadeHeight,
                                      width: scanBoxSize,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            context.colorScheme.primary.withValues(alpha: 0.25),
                                            context.colorScheme.primary.withValues(alpha: 0.0),
                                          ],
                                          begin: Alignment.topCenter,
                                          end: Alignment.bottomCenter,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
          fit: BoxFit.cover,
          onDetect: (capture) => onDetect(currentContext, capture),
        ),
        Positioned(
          top: 32.w,
          child: SizedBox(
              width: context.screenWidth,
              child: Assets.images_icons_ic_login_logo.svg(
                width: 140.w,
                height: 28.w,
                colorFilter: ColorFilter.mode(context.colorScheme.onPrimary, BlendMode.srcIn),
              )),
        ),
        Positioned(
          top: 488.w,
          child: SizedBox(
            width: context.screenWidth,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: 26.w,
                  child: UiText.text(
                    context.text.scan_qr_ode,
                    context.colorScheme.onPrimary,
                    20.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                UiSizeBox.gapVertical(12.w),
                SizedBox(
                  width: 326.w,
                  height: 32.w,
                  child: UiText.text(
                    context.text.scan_qr_ode_info,
                    context.colorScheme.onSecondary,
                    12.sp,
                    fontWeight: FontWeight.w500,
                    maxLines: 2,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildQrCompateView(BuildContext context, LinkDesktopWalletState state) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        UiSizeBox.gapVertical(8.w),
        context.themeImgStyles.loginLogo.svg(
          width: 358.w,
          height: 358.w,
        ),
        UiSizeBox.gapVertical(46.w),
        SizedBox(
          height: 68.w,
          child: Center(
            child: UiText.text(
              state is Waiting
                  ? context.text.link_desktop_wallet_qr_pending
                  : state is Linking
                      ? context.text.link_desktop_wallet_qr_link
                      : "",
              context.colorScheme.onPrimary,
              20.sp,
              fontWeight: FontWeight.w600,
              height: 1.3,
              maxLines: 2,
            ),
          ),
        ),
        UiSizeBox.gapVertical(62.w),
        SizedBox(
          width: 60.w,
          height: 60.w,
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(context.colorScheme.onPrimary),
            strokeWidth: 4.w,
          ),
        ),
        UiSizeBox.gapVertical(56.w),
        // SizedBox(
        //   height: 12.w,
        //   child: UiText.text(
        //     context.text.link_desktop_wallet_protected_by_privy,
        //     context.colorScheme.onPrimary,
        //     12.sp,
        //     fontWeight: FontWeight.w400,
        //   ),
        // ),
        Assets.images_icons_ic_privy_tips.svg(
            width: 118.w,
            height: 10.w,
            colorFilter: ColorFilter.mode(context.colorScheme.onPrimary, BlendMode.srcIn)),
        UiSizeBox.gapVertical(12.w),
        SizedBox(
          width: 326.w,
          height: 32.w,
          child: UiText.text(
            context.text.link_desktop_wallet_protected_by_privy_info,
            context.colorScheme.onSecondary,
            10.sp,
            fontWeight: FontWeight.w500,
            maxLines: 2,
          ),
        ),
      ],
    );
  }
}

class _DashedLinePainter extends CustomPainter {
  final Color color;
  final double dashWidth;
  final double dashSpace;
  final double strokeWidth;

  _DashedLinePainter({
    required this.color,
    this.dashWidth = 8,
    this.dashSpace = 6,
    this.strokeWidth = 2,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;
    double startX = 0;
    final y = size.height / 2;
    while (startX < size.width) {
      final endX = (startX + dashWidth).safeClamp(0.0, size.width);
      canvas.drawLine(Offset(startX, y), Offset(endX, y), paint);
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _SquareHoleClipper extends CustomClipper<Path> {
  final Offset holeCenter;
  final Size holeSize;

  _SquareHoleClipper({required this.holeCenter, required this.holeSize});

  @override
  Path getClip(Size size) {
    return Path()
      ..addRect(Rect.fromLTWH(0, 0, size.width, size.height)) // 整个背景
      ..addRect(Rect.fromCenter(
        center: Offset(holeSize.width, holeSize.height) * 0.5 + holeCenter,
        width: holeSize.width,
        height: holeSize.height,
      )) // 挖空的正方形
      ..fillType = PathFillType.evenOdd; // 关键：奇偶填充规则
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
