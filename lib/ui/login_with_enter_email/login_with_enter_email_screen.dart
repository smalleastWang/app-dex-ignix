import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/extensions/string_ext.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/ui/common/shared/ui_button.dart';
import 'package:ignix/ui/common/shared/ui_size.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:ignix/ui/login_with_enter_email/bloc/login_with_enter_email_bloc.dart';
import 'package:ignix/ui/login_with_enter_email/bloc/login_with_enter_email_event.dart';
import 'package:ignix/ui/login_with_enter_email/bloc/login_with_enter_email_state.dart';
import 'package:ignix/ui/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';

enum LoginLocation {
  inWelcome,
  inOther;
}

class LoginWithEnterEmailScreen extends StatefulWidget {
  final LoginLocation loginLocation;

  const LoginWithEnterEmailScreen({super.key, required this.loginLocation});

  @override
  State<StatefulWidget> createState() => _LoginWithEnterEmailScreenState();
}

class _LoginWithEnterEmailScreenState extends State<LoginWithEnterEmailScreen> {
  final FocusNode _emailFocusNode = FocusNode();
  final TextEditingController _emailController = TextEditingController();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _emailFocusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _emailFocusNode.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Assets.images_icons_ic_back
              .svg(colorFilter: ColorFilter.mode(context.colorScheme.onPrimary, BlendMode.srcIn)),
          onPressed: () => context.pop(),
        ),
        title: Text(context.text.login_email),
        centerTitle: true,
      ),
      body: BlocProvider(
        create: (context) => getIt<LoginWithEnterEmailBloc>(),
        child: BlocListener<LoginWithEnterEmailBloc, LoginWithEnterEmailState>(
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
            } else if (state is SentCode) {
              LoginWithVerifyEmailCodeRoute(email: state.email, loginLocation: widget.loginLocation).push(context);
            }
          },
          child: BlocBuilder<LoginWithEnterEmailBloc, LoginWithEnterEmailState>(
            builder: (context, state) {
              return SafeArea(
                child: UiSize.screenPaddingHorizontal(
                  Column(
                    children: [
                      UiSizeBox.gapVertical(32.w),
                      Assets.images_icons_ic_login_logo.svg(
                          width: 140.w,
                          height: 28.w,
                          colorFilter: ColorFilter.mode(context.colorScheme.onPrimary, BlendMode.srcIn)),
                      UiSizeBox.gapVertical(32.w),
                      TextField(
                        focusNode: _emailFocusNode,
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        style: UiText.textStyle(context.colorScheme.onPrimary, 14.sp, fontWeight: FontWeight.w500),
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: context.colorScheme.secondary,
                          contentPadding: EdgeInsets.all(16.w),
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
                          hintText: context.text.login_with_email_enter_your_email,
                          hintStyle: UiText.textStyle(context.colorScheme.onSecondary, 14.sp, fontWeight: FontWeight.w500),
                        ),
                        onChanged: (value) {
                          context
                              .read<LoginWithEnterEmailBloc>()
                              .add(LoginWithEnterEmailEvent.check(email: _emailController.text));
                        },
                      ),
                      UiSizeBox.gapVertical(16.w),
                      UiButton.btnOfStyle1(
                        context,
                        title: context.text.login_with_email_confirm,
                        height: 46.w,
                        onPressed: state is ValidEmail
                            ? () => context
                                .read<LoginWithEnterEmailBloc>()
                                .add(LoginWithEnterEmailEvent.send(email: state.email))
                            : null,
                      ),
                      Spacer(),
                      Assets.images_icons_ic_privy_tips.svg(
                          width: 118.w,
                          height: 10.w,
                          colorFilter: ColorFilter.mode(context.colorScheme.onPrimary, BlendMode.srcIn)),
                      UiSizeBox.gapVertical(13.w),
                      context.text.login_with_email_privy_info.toText(
                        context.colorScheme.onSecondary,
                        10.sp,
                        fontWeight: FontWeight.w500,
                        maxLines: 2,
                      )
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
}
