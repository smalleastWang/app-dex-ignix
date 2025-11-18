import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/extensions/double_ext.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/generated/colors.gen.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:ignix/ui/profile_withdraw_qr/bloc/profile_withdraw_qr_bloc.dart';
import 'package:ignix/ui/profile_withdraw_qr/bloc/profile_withdraw_qr_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ProfileWithdrawQrScreen extends StatefulWidget {
  const ProfileWithdrawQrScreen({super.key});

  @override
  State<ProfileWithdrawQrScreen> createState() => _ProfileWithdrawQrScreenState();
}

class _ProfileWithdrawQrScreenState extends State<ProfileWithdrawQrScreen> with SingleTickerProviderStateMixin {
  MobileScannerController cameraController = MobileScannerController(
    detectionSpeed: DetectionSpeed.noDuplicates, // 避免重复检测
    detectionTimeoutMs: 250, // 检测超时时间
    formats: [BarcodeFormat.qrCode], // 如果只扫二维码可以指定
    returnImage: false, // 不需要返回图像可以设为false提升性能
  );
  final double scanBoxSize = 334.w;
  late AnimationController _controller;
  late Animation<double> _animation;

  bool isBack = false;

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

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ProfileWithdrawQrBloc>(),
      child: BlocListener<ProfileWithdrawQrBloc, ProfileWithdrawQrState>(
        listener: (context, state) {
          if (state is Granted) {
          } else if (state is PermanentlyDenied) {
            /// TODO: - 打开设置
            // openAppSettings();
          } else if (state is Denied) {
            /// TODO: -
            // context.pop();
          }
        },
        child: Scaffold(
          extendBodyBehindAppBar: true,
          appBar: AppBar(
            elevation: 0,
            leading: IconButton(
              icon:  Assets.images_icons_ic_back.svg(colorFilter: ColorFilter.mode(context.colorScheme.onPrimary, BlendMode.srcIn)),
              onPressed: () => context.pop(),
            ),
            title: Text(context.text.profile_transfer_scan_qr_code),
          ),
          body: SafeArea(
            bottom: false,
            child: _buildQrView(context),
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
          onDetect: (capture) {
            String? code = capture.barcodes.first.rawValue;

            if (!isBack && code != null) {
              isBack = true;
              cameraController.pause();
              if (mounted) {
                currentContext.pop(code);
              }
            }
          },
        ),
        Positioned(
          top: 586.w,
          child: SizedBox(
            width: context.screenWidth,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 36.w,
                  height: 36.w,
                  decoration: BoxDecoration(
                    border: Border.all(
                      width: 1.w,
                      color: context.themeColors.line,
                    ),
                    borderRadius: BorderRadius.circular(8.w),
                  ),
                  child: Center(
                    child: Assets.images_icons_ic_image.svg(
                      width: 24.w,
                      height: 24.w,
                    ),
                  ),
                ),
                UiSizeBox.gapVertical(12.w),
                UiText.text(
                  context.text.profile_transfer_upload_qr_code,
                  ColorName.white,
                  12.sp,
                  fontWeight: FontWeight.w500,
                ),
              ],
            ),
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
