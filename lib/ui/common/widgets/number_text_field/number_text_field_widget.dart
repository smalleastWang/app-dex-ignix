import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/extensions/string_ext.dart';
import 'package:ignix/generated/colors.gen.dart';
import 'package:ignix/ui/common/widgets/number_text_field/number_input_formatters.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:keyboard_actions/keyboard_actions.dart';

class NumberTextFieldWidget extends StatefulWidget {
  final TextEditingController? controller;
  final FocusNode focusNode;

  final String? hintText;
  final Color? hintColor;
  final Widget? suffix;
  final Widget? prefix;
  final TextAlign textAlign;

  final bool enabled;
  final ValueChanged<String>? onChanged;
  final NumberInputType inputType;

  final double? minValue;
  final double? maxValue;
  final ValueChanged<ValueLimitError>? onValueExceeded;

  final int? precision;
  final bool preventFirstZero;

  const NumberTextFieldWidget({
    super.key,
    this.controller,
    required this.focusNode,
    this.hintText,
    this.hintColor,
    this.suffix,
    this.prefix,
    this.textAlign = TextAlign.start,
    this.enabled = true,
    this.onChanged,
    this.inputType = NumberInputType.positive,
    this.minValue,
    this.maxValue,
    this.onValueExceeded,
    this.precision,
    this.preventFirstZero = false,
  });

  @override
  State<NumberTextFieldWidget> createState() => _NumberTextFieldWidgetState();
}

class _NumberTextFieldWidgetState extends State<NumberTextFieldWidget> {
  @override
  Widget build(BuildContext context) {
    return KeyboardActions(
      config: KeyboardActionsConfig(
        keyboardActionsPlatform: KeyboardActionsPlatform.ALL,
        keyboardBarColor: ColorName.white,
        nextFocus: false,
        actions: [
          KeyboardActionsItem(
            focusNode: widget.focusNode,
            displayActionBar: true,
            displayArrows: false,
            displayDoneButton: false,
            toolbarButtons: [
              (node) {
                return GestureDetector(
                  onTap: () => node.unfocus(),
                  child: Padding(
                    padding: EdgeInsets.all(8.0),
                    child: context.text.keyboard_toolbar_done.toText(ColorName.black, 16.sp),
                  ),
                );
              }
            ],
          ),
        ],
      ),
      child: Center(
        child: TextField(
          focusNode: widget.focusNode,
          enableInteractiveSelection: false,
          contextMenuBuilder: (context, editableTextState) => const SizedBox.shrink(),
          controller: widget.controller,
          enabled: widget.enabled,
          keyboardType: NumberInputFormatters.getKeyboardType(widget.inputType),
          inputFormatters: NumberInputFormatters.createFormatters(
            inputType: widget.inputType,
            minValue: widget.minValue,
            maxValue: widget.maxValue,
            onValueExceeded: widget.onValueExceeded,
            precision: widget.precision,
          ),
          style: context.ts.labelValue.sp12.w500.style,
          textAlignVertical: TextAlignVertical.center,
          textAlign: widget.textAlign,
          maxLines: 1,
          decoration: InputDecoration(
            isDense: true,
            filled: false,
            hintText: widget.hintText,
            contentPadding: EdgeInsets.zero,
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            errorBorder: InputBorder.none,
            prefix: widget.prefix == null
                ? null
                : Padding(
                    padding: EdgeInsets.only(right: 8.w),
                    child: widget.prefix,
                  ),
            suffix: widget.suffix == null
                ? null
                : Padding(
                    padding: EdgeInsets.only(left: 8.w),
                    child: widget.suffix,
                  ),
            hintStyle: context.ts.label.sp12.w500.style,
            floatingLabelBehavior: FloatingLabelBehavior.always,
          ),
          onChanged: (value) {
            String processedValue = value;

            // 如果开启了防止第一个字符为0的功能，且第一个字符是0，则替换为1
            if (widget.preventFirstZero && processedValue.isNotEmpty && processedValue[0] == '0') {
              processedValue = '1${processedValue.substring(1)}';

              // 更新 controller 的值，保持光标位置
              final controller = widget.controller;
              if (controller != null) {
                final currentSelection = controller.selection;
                controller.value = controller.value.copyWith(
                  text: processedValue,
                  selection: currentSelection,
                );
              }
            }

            final onChange = widget.onChanged;
            if (onChange != null) {
              onChange(processedValue.replaceAll(",", ""));
            }
          },
        ),
      ),
    );
  }
}
