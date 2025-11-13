import 'package:iginx/core/di/injection_locator.dart';
import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/core/extensions/string_ext.dart';
import 'package:iginx/generated/assets.gen.dart';
import 'package:iginx/ui/common/bloc/auth/auth_bloc.dart';
import 'package:iginx/ui/common/bloc/auth/auth_event.dart';
import 'package:iginx/ui/common/shared/ui_size.dart';
import 'package:iginx/ui/common/shared/ui_size_box.dart';
import 'package:iginx/ui/common/shared/ui_text.dart';
import 'package:iginx/ui/common/widgets/loading/loading_widget.dart';
import 'package:iginx/ui/login_with_enter_email/login_with_enter_email_screen.dart';
import 'package:iginx/ui/login_with_verify_email_code/bloc/login_count_down_bloc.dart';
import 'package:iginx/ui/login_with_verify_email_code/bloc/login_count_down_event.dart';
import 'package:iginx/ui/login_with_verify_email_code/bloc/login_count_down_state.dart';
import 'package:iginx/ui/login_with_verify_email_code/bloc/login_with_verify_email_code_bloc.dart';
import 'package:iginx/ui/login_with_verify_email_code/bloc/login_with_verify_email_code_event.dart';
import 'package:iginx/ui/login_with_verify_email_code/bloc/login_with_verify_email_code_state.dart';
import 'package:iginx/ui/routes/app_routes.dart';
import 'package:iginx/ui/settings/bloc/account_bloc.dart';
import 'package:iginx/ui/settings/bloc/account_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:pinput/pinput.dart';
import 'package:toastification/toastification.dart';

class LoginWithVerifyEmailCodeScreen extends StatefulWidget {
  final String email;
  final LoginLocation loginLocation;

  const LoginWithVerifyEmailCodeScreen({super.key, required this.email, required this.loginLocation});

  @override
  State<StatefulWidget> createState() => _LoginWithVerifyEmailCodeScreenState();
}

class _LoginWithVerifyEmailCodeScreenState extends State<LoginWithVerifyEmailCodeScreen> {
  final FocusNode _codeFocusNode = FocusNode();
  final TextEditingController _codeController = TextEditingController();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _codeFocusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _codeFocusNode.dispose();
    _codeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      height: 48.w,
      width: 48.w,
      textStyle: UiText.textStyle(context.colorScheme.onPrimary, 20.sp, fontWeight: FontWeight.w600),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.w),
        color: context.colorScheme.secondary,
        // border: Border.all(color: ColorName.white, width: 1.w),
      ),
    );

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Assets.images_icons_ic_back.svg(
            colorFilter: ColorFilter.mode(context.colorScheme.onPrimary, BlendMode.srcIn),
          ),
          onPressed: () => context.pop(),
        ),
        title: Text(context.text.login_email),
        centerTitle: true,
      ),
      body: MultiBlocProvider(
        providers: [
          BlocProvider<LoginWithVerifyEmailCodeBloc>(
            create: (context) => getIt<LoginWithVerifyEmailCodeBloc>(),
          ),
          BlocProvider<LoginCountDownBloc>(
            create: (context) => getIt<LoginCountDownBloc>()..add(LoginCountDownEvent.startCountdown()),
          ),
        ],
        child: BlocListener<LoginWithVerifyEmailCodeBloc, LoginWithVerifyEmailCodeState>(
          listener: (context, state) {
            if (state is SentEmailFailure) {
              toastification.show(
                context: context,
                type: ToastificationType.error,
                style: ToastificationStyle.flatColored,
                title: Text(context.text.login_with_email_email_send_failed),
                alignment: Alignment.topCenter,
                autoCloseDuration: const Duration(seconds: 4),
                borderRadius: BorderRadius.circular(12.0),
              );
            } else if (state is VerifyEmailFailure) {
              dismissLoading(context);
              toastification.show(
                context: context,
                type: ToastificationType.error,
                style: ToastificationStyle.flatColored,
                title: Text(state.message),
                alignment: Alignment.topCenter,
                autoCloseDuration: const Duration(seconds: 4),
                borderRadius: BorderRadius.circular(12.0),
              );
            } else if (state is LoginFailure) {
              dismissLoading(context);
              toastification.show(
                context: context,
                type: ToastificationType.error,
                style: ToastificationStyle.flatColored,
                title: Text(state.message),
                alignment: Alignment.topCenter,
                autoCloseDuration: const Duration(seconds: 4),
                borderRadius: BorderRadius.circular(12.0),
              );
            } else if (state is LoginSuccess) {
              dismissLoading(context);

              context.read<AuthBloc>().add(AuthEvent.login());
              context.read<AccountBloc>().add(AccountEvent.refreshAccountInfo());

              Future.delayed(Duration(seconds: 2)).then((val) {
                if (context.mounted) {
                  if (widget.loginLocation == LoginLocation.inOther) {
                    Navigator.of(context).pop();
                  } else {
                    MainScreenRoute().go(context);
                  }
                }
              });
            } else if (state is Verifying) {
              showLoading(context, message: context.text.login_with_email_verify_logging);
            }
          },
          child: BlocBuilder<LoginWithVerifyEmailCodeBloc, LoginWithVerifyEmailCodeState>(
            builder: (context, state) {
              if (state is LoginSuccess) {
                return Center(
                  child: _buildLoading(context),
                );
              }
              return SafeArea(
                child: UiSize.screenPaddingHorizontal(
                  Column(
                    children: [
                      UiSizeBox.gapVertical(32.w),
                      Assets.images_icons_ic_login_logo.svg(
                        width: 140.w,
                        height: 28.w,
                        colorFilter: ColorFilter.mode(context.colorScheme.onPrimary, BlendMode.srcIn),
                      ),
                      UiSizeBox.gapVertical(32.w),
                      context.text.login_with_verify_email_please_enter_verification_code_1
                          .toText(context.colorScheme.onPrimary, 20.sp, fontWeight: FontWeight.w600),
                      UiSizeBox.gapVertical(12.w),
                      Text.rich(
                        textAlign: TextAlign.center,
                        TextSpan(
                          style: UiText.textStyle(context.colorScheme.onSecondary, 12.sp, fontWeight: FontWeight.w500),
                          children: [
                            TextSpan(text: context.text.login_with_verify_email_please_enter_verification_code_2),
                            TextSpan(
                              text: widget.email,
                              style:
                                  UiText.textStyle(context.colorScheme.onPrimary, 12.sp, fontWeight: FontWeight.w500),
                            ),
                            TextSpan(text: context.text.login_with_verify_email_please_enter_verification_code_3),
                          ],
                        ),
                      ),
                      UiSizeBox.gapVertical(32.w),
                      Pinput(
                        length: 6,
                        autofillHints: null,
                        controller: _codeController,
                        focusNode: _codeFocusNode,
                        separatorBuilder: (index) => SizedBox(width: 10.w),
                        hapticFeedbackType: HapticFeedbackType.lightImpact,
                        forceErrorState: state is VerifyEmailFailure,
                        onCompleted: (pin) {
                          context
                              .read<LoginWithVerifyEmailCodeBloc>()
                              .add(LoginWithVerifyEmailCodeEvent.verify(email: widget.email, pin: pin));
                        },
                        defaultPinTheme: defaultPinTheme,
                        focusedPinTheme: defaultPinTheme.copyWith(
                          decoration: defaultPinTheme.decoration!.copyWith(
                            border: Border.all(color: context.colorScheme.primary, width: 1.w),
                          ),
                        ),
                        submittedPinTheme: defaultPinTheme,
                        errorPinTheme: defaultPinTheme.copyBorderWith(
                          border: Border.all(color: context.colorScheme.error, width: 1.w),
                        ),
                      ),
                      UiSizeBox.gapVertical(16.w),
                      Row(
                        children: [
                          context.text.login_with_email_didnt_get_an_email.toText(
                            context.colorScheme.onSecondary,
                            12.sp,
                            fontWeight: FontWeight.w500,
                          ),
                          Spacer(),
                          BlocBuilder<LoginCountDownBloc, LoginCountDownState>(
                            builder: (context, state) {
                              return InkWell(
                                onTap: state.seconds == 0
                                    ? () {
                                        context
                                            .read<LoginWithVerifyEmailCodeBloc>()
                                            .add(LoginWithVerifyEmailCodeEvent.send(email: widget.email));
                                        context.read<LoginCountDownBloc>().add(LoginCountDownEvent.startCountdown());
                                      }
                                    : null,
                                child: Text.rich(
                                  TextSpan(
                                    children: [
                                      TextSpan(
                                        text: context.text.login_with_verify_email_resend_code,
                                        style: UiText.textStyle(context.colorScheme.onPrimary, 12.sp,
                                            fontWeight: FontWeight.w500),
                                      ),
                                      if (state.seconds != 0) ...[
                                        TextSpan(
                                          text: " (${state.seconds}s)",
                                          style: UiText.textStyle(context.colorScheme.primary, 12.sp,
                                              fontWeight: FontWeight.w500),
                                        )
                                      ]
                                    ],
                                  ),
                                ),
                              );
                            },
                          )
                        ],
                      ),
                      Spacer(),
                      Assets.images_icons_ic_privy_tips.svg(
                        width: 118.w,
                        height: 10.w,
                        colorFilter: ColorFilter.mode(context.colorScheme.onPrimary, BlendMode.srcIn),
                      ),
                      UiSizeBox.gapVertical(13.w),
                      context.text.login_with_email_privy_info.toText(
                        context.colorScheme.onSecondary,
                        10.sp,
                        fontWeight: FontWeight.w500,
                        maxLines: 2,
                      ),
                      UiSizeBox.gapVertical(20.w),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildLoading(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          context.themeImgStyles.loginLogo.svg(
            width: 358.w,
            height: 358.w,
          ),
          UiText.text(
            context.text.login_with_email_loading_account,
            context.colorScheme.onPrimary,
            20.sp,
            fontWeight: FontWeight.w600,
            maxLines: 2,
          ),
          UiSizeBox.gapVertical(56.w),
          SizedBox(
            width: 60.w,
            height: 60.w,
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(context.colorScheme.onPrimary),
              strokeWidth: 4.w,
            ),
          ),
          Spacer(),
          Assets.images_icons_ic_privy_tips.svg(
            width: 118.w,
            height: 10.w,
            colorFilter: ColorFilter.mode(context.colorScheme.onPrimary, BlendMode.srcIn),
          ),
          UiSizeBox.gapVertical(12.w),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 32.w),
            child: UiText.text(
              context.text.link_desktop_wallet_protected_by_privy_info,
              context.colorScheme.onSecondary,
              10.sp,
              fontWeight: FontWeight.w500,
              maxLines: 2,
            ),
          ),
          UiSizeBox.gapVertical(20.w),
        ],
      ),
    );
  }
}
