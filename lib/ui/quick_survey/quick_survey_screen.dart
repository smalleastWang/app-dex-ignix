import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/ui/common/shared/ui_button.dart';
import 'package:ignix/ui/common/shared/ui_size.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:ignix/ui/common/widgets/dashed_underline_input_border.dart';
import 'package:ignix/ui/quick_survey/bloc/quick_survey_event.dart';
import 'package:ignix/ui/quick_survey/bloc/quick_survey_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';

import 'bloc/quick_survey_bloc.dart';

class QuickSurveyScreen extends StatefulWidget {
  const QuickSurveyScreen({
    super.key,
  });

  @override
  State<StatefulWidget> createState() => _QuickSurveyScreenState();
}

class _QuickSurveyScreenState extends State<QuickSurveyScreen> {
  final _q1Controller = TextEditingController();
  final _q3Controller = TextEditingController();

  late final Map<String, String> _q1 = {
    "A": context.text.quick_survey_og_nft,
    "B": context.text.quick_survey_x_kol,
    "C": context.text.quick_survey_search_engine,
    "D": context.text.quick_survey_others,
  };

  late final Map<String, String> _q2 = {
    "A": context.text.quick_survey_web,
    "B": context.text.quick_survey_app,
  };

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<QuickSurveyBloc>()..add(QuickSurveyEvent.initialize()),
      child: BlocListener<QuickSurveyBloc, QuickSurveyState>(
        listener: (context, state) {
          if (state.failureMessage != null) {
            toastification.show(
              context: context,
              type: ToastificationType.error,
              style: ToastificationStyle.flatColored,
              title: Text(state.failureMessage!),
              alignment: Alignment.topCenter,
              autoCloseDuration: const Duration(seconds: 4),
              borderRadius: BorderRadius.circular(12.0),
            );
          }
        },
        listenWhen: (previous, current) {
          if (previous.failureMessage != current.failureMessage && current.failureMessage != null) {
            return current.failureMessage != null;
          }
          return false;
        },
        child: Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon:  Assets.images_icons_ic_back.svg(colorFilter: ColorFilter.mode(context.colorScheme.onPrimary, BlendMode.srcIn)),
              onPressed: () => context.pop(),
            ),
            title: Text(context.text.quick_survey),
          ),
          body: SafeArea(
            child: UiSize.screenPaddingHorizontal(
              BlocBuilder<QuickSurveyBloc, QuickSurveyState>(
                builder: (context, state) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.all(16.w),
                        child: UiText.text(
                          context.text.quick_survey_info,
                          context.colorScheme.onSecondary,
                          12.sp,
                          fontWeight: FontWeight.w400,
                          height: 1.3,
                          maxLines: 2,
                          textAlign: TextAlign.start,
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: UiText.text(
                          context.text.quick_survey_questions,
                          context.colorScheme.onPrimary,
                          14.sp,
                          fontWeight: FontWeight.w600,
                          height: 1.3,
                        ),
                      ),
                      UiSizeBox.gapVertical(16.w),
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              _buildQuestion1(context),
                              UiSizeBox.gapVertical(16.w),
                              _buildQuestion2(context),
                              UiSizeBox.gapVertical(16.w),
                              _buildQuestion3(context),
                            ],
                          ),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.all(16.w),
                        child: UiButton.btnOfStyle1(
                          height: 42.w,
                          context,
                          title: context.text.quick_survey_submit,
                          onPressed: state.isFormValid
                              ? () => context.read<QuickSurveyBloc>().add(QuickSurveyEvent.submit())
                              : null,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQuestion1(BuildContext context) {
    return BlocSelector<QuickSurveyBloc, QuickSurveyState, String>(
      selector: (state) => state.q1,
      builder: (context, q1) {
        return Container(
          margin: EdgeInsets.symmetric(horizontal: 16.w),
          decoration: BoxDecoration(
            border: Border.all(
              color: context.colorScheme.secondary,
              width: 1.w,
            ),
            borderRadius: BorderRadius.circular(12.w),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(12.w),
                child: UiText.text(
                  context.text.quick_survey_q1,
                  context.colorScheme.onPrimary,
                  14.sp,
                  fontWeight: FontWeight.w500,
                  textAlign: TextAlign.start,
                  maxLines: 2,
                ),
              ),
              ..._q1.entries.map((entry) {
                return InkWell(
                  onTap: () => context.read<QuickSurveyBloc>().add(QuickSurveyEvent.validateQ1(q1: entry.key)),
                  child: SizedBox(
                    height: 36.w,
                    width: double.infinity,
                    child: Row(
                      children: [
                        Checkbox(
                          activeColor: context.colorScheme.primary,
                          checkColor: context.themeColors.background,
                          value: q1 == entry.key,
                          onChanged: (bool? isChanged) {},
                        ),
                        UiText.text(
                          entry.value,
                          context.colorScheme.onPrimary,
                          12.sp,
                          fontWeight: FontWeight.w500,
                          textAlign: TextAlign.start,
                        ),
                      ],
                    ),
                  ),
                );
              }),
              UiSizeBox.gapVertical(12.w),
              if (q1 == "D") ...[
                Container(
                  height: 40.w,
                  padding: EdgeInsets.symmetric(vertical: 12.w, horizontal: 16.w),
                  child: TextField(
                    maxLines: 1,
                    controller: _q1Controller,
                    textAlignVertical: TextAlignVertical.center,
                    inputFormatters: [
                      LengthLimitingTextInputFormatter(50),
                    ],
                    decoration: InputDecoration(
                      fillColor: Colors.transparent,
                      contentPadding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 14.w),
                      errorText: null,
                      border: DashedUnderlineInputBorder(
                        color: context.colorScheme.onPrimary,
                        dashPattern: [4, 2],
                      ),
                      enabledBorder: DashedUnderlineInputBorder(
                        color: context.colorScheme.onPrimary,
                        dashPattern: [4, 2],
                      ),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: context.colorScheme.primary,
                        ),
                      ),
                      hintText: context.text.quick_survey_short_answer,
                      hintStyle: UiText.textStyle(context.colorScheme.onSecondary, 12.sp, fontWeight: FontWeight.w500),
                    ),
                    style: UiText.textStyle(context.colorScheme.onPrimary, 12.sp, fontWeight: FontWeight.w500),
                    keyboardType: TextInputType.text,
                    onChanged: (_) => context
                        .read<QuickSurveyBloc>()
                        .add(QuickSurveyEvent.validateQ1(q1: q1, other: _q1Controller.text)),
                  ),
                ),
                UiSizeBox.gapVertical(12.w),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildQuestion2(BuildContext context) {
    return BlocSelector<QuickSurveyBloc, QuickSurveyState, String>(
      selector: (state) => state.q2,
      builder: (context, q2) {
        return Container(
          margin: EdgeInsets.symmetric(horizontal: 16.w),
          decoration: BoxDecoration(
            border: Border.all(
              color: context.colorScheme.secondary,
              width: 1.w,
            ),
            borderRadius: BorderRadius.circular(12.w),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(12.w),
                child: UiText.text(
                  context.text.quick_survey_q2,
                  context.colorScheme.onPrimary,
                  14.sp,
                  fontWeight: FontWeight.w500,
                  textAlign: TextAlign.start,
                  maxLines: 2,
                ),
              ),
              ..._q2.entries.map((entry) {
                return InkWell(
                  onTap: () => context.read<QuickSurveyBloc>().add(QuickSurveyEvent.validateQ2(q2: entry.key)),
                  child: SizedBox(
                    height: 36.w,
                    width: double.infinity,
                    child: Row(
                      children: [
                        Checkbox(
                          activeColor: context.colorScheme.primary,
                          checkColor: context.themeColors.background,
                          value: q2 == entry.key,
                          onChanged: (bool? isChanged) {},
                        ),
                        UiText.text(
                          entry.value,
                          context.colorScheme.onPrimary,
                          12.sp,
                          fontWeight: FontWeight.w500,
                          textAlign: TextAlign.start,
                        ),
                      ],
                    ),
                  ),
                );
              }),
              UiSizeBox.gapVertical(12.w),
            ],
          ),
        );
      },
    );
  }

  Widget _buildQuestion3(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        border: Border.all(
          color: context.colorScheme.secondary,
          width: 1.w,
        ),
        borderRadius: BorderRadius.circular(12.w),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            child: UiText.text(
              context.text.quick_survey_q3,
              context.colorScheme.onPrimary,
              14.sp,
              fontWeight: FontWeight.w500,
              textAlign: TextAlign.start,
              maxLines: 2,
            ),
          ),
          UiSizeBox.gapVertical(12.w),
          Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: context.colorScheme.secondary,
              borderRadius: BorderRadius.circular(8.w),
            ),
            child: TextField(
              maxLines: null,
              minLines: 10,
              controller: _q3Controller,
              textAlignVertical: TextAlignVertical.center,
              inputFormatters: [
                LengthLimitingTextInputFormatter(200),
              ],
              decoration: InputDecoration(
                contentPadding: EdgeInsets.zero,
                fillColor: context.colorScheme.secondary,
                errorText: null,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                hintText: context.text.quick_survey_detailed_answer,
                hintStyle: UiText.textStyle(context.colorScheme.onSecondary, 12.sp, fontWeight: FontWeight.w500),
              ),
              style: UiText.textStyle(context.colorScheme.onPrimary, 12.sp, fontWeight: FontWeight.w500),
              keyboardType: TextInputType.text,
              onChanged: (_) =>
                  context.read<QuickSurveyBloc>().add(QuickSurveyEvent.validateQ3(q3: _q3Controller.text)),
            ),
          ),
          UiSizeBox.gapVertical(12.w),
        ],
      ),
    );
  }
}
