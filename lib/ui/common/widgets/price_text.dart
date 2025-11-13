import 'package:iginx/core/constants.dart';
import 'package:iginx/core/di/injection_locator.dart';
import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/core/extensions/decimal_ext.dart';
import 'package:iginx/core/extensions/string_ext.dart';
import 'package:iginx/core/utils/number_utils.dart';
import 'package:iginx/generated/colors.gen.dart';
import 'package:iginx/service/decimal_config_service.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

enum PriceMode { price, balance }

class PriceText extends StatefulWidget {
  final String? pairId;
  final String? price;
  final double? fontSize;
  final FontWeight? fontWeight;
  final bool? needDollarSymbol;
  final PriceMode? priceMode;
  final TextAlign? textAlign;
  final Color? color;
  final double? width;
  final bool enableShowZero;
  final bool enablePrecisionOptimization;
  final bool enableUnderline;

  const PriceText(
    this.pairId,
    this.price, {
    super.key,
    this.fontSize,
    this.fontWeight,
    this.needDollarSymbol = false,
    this.priceMode,
    this.textAlign = TextAlign.end,
    this.color,
    this.enableShowZero = true,
    this.width,
    this.enablePrecisionOptimization = false,
    this.enableUnderline = false,
  });

  @override
  State<PriceText> createState() => _PriceTextState();
}

class _PriceTextState extends State<PriceText> {
  String? _previousPrice;
  late Color _color = context.colorScheme.onPrimary;
  final DecimalConfigService _decimalConfigService = getIt<DecimalConfigService>();

  static const Map<String, String> _subscriptNumbers = {
    '0': '₀',
    '1': '₁',
    '2': '₂',
    '3': '₃',
    '4': '₄',
    '5': '₅',
    '6': '₆',
    '7': '₇',
    '8': '₈',
    '9': '₉',
  };

  @override
  void didUpdateWidget(PriceText oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_previousPrice != null && widget.price != _previousPrice && widget.price != null && widget.color == null) {
      switch (NumberUtils.compareStringNumbers(_previousPrice!, widget.price!)) {
        case CompareResult.greater:
          setState(() {
            _color = context.themeColors.priceDown;
          });
        case CompareResult.less:
          setState(() {
            _color = context.themeColors.priceUp;
          });
        case CompareResult.equal:
          setState(() {
            _color = context.themeColors.labelValue;
          });
      }
    }
    _previousPrice = widget.price;
  }

  @override
  Widget build(BuildContext context) {
    if (widget.price.isNullOrEmpty() ||
        widget.price == "--" ||
        (!widget.enableShowZero && NumberUtils.isZero(widget.price))) {
      return '--'.toText(
        widget.color ?? _color,
        widget.fontSize ?? 12.sp,
        fontWeight: widget.fontWeight ?? FontWeight.w400,
        textAlign: widget.textAlign ?? TextAlign.end,
      );
    }

    if (widget.enablePrecisionOptimization) {
      return _buildOptimizedPriceText();
    } else {
      final formattedPrice = _formatPrice();
      return formattedPrice.toText(
        widget.color == null ? _color : widget.color!,
        widget.fontSize ?? 12.sp,
        fontWeight: widget.fontWeight ?? FontWeight.w400,
        textAlign: widget.textAlign ?? TextAlign.end,
        isUnderline: widget.enableUnderline,
      );
    }
  }

  Widget _buildOptimizedPriceText() {
    final optimizedResult = _getOptimizedPriceDisplay();

    if (optimizedResult['hasOptimization'] == false) {
      return (optimizedResult['text'] as String).toText(
        widget.color == null ? _color : widget.color!,
        widget.fontSize ?? 12.sp,
        fontWeight: widget.fontWeight ?? FontWeight.w400,
        textAlign: widget.textAlign ?? TextAlign.end,
      );
    }

    return RichText(
      textAlign: widget.textAlign ?? TextAlign.end,
      text: TextSpan(
        children: optimizedResult['spans'] as List<TextSpan>,
      ),
    );
  }

  Map<String, dynamic> _getOptimizedPriceDisplay() {
    final formattedPrice = _formatPrice();
    final baseColor = widget.color ?? _color;
    final baseFontSize = widget.fontSize ?? 12.sp;
    final baseFontWeight = widget.fontWeight ?? FontWeight.w400;

    if (!formattedPrice.contains('.')) {
      return {
        'hasOptimization': false,
        'text': formattedPrice,
      };
    }

    final parts = formattedPrice.split('.');
    final integerPart = parts[0];
    final decimalPart = parts[1];

    int leadingZeros = 0;
    for (int i = 0; i < decimalPart.length; i++) {
      if (decimalPart[i] == '0') {
        leadingZeros++;
      } else {
        break;
      }
    }

    if (leadingZeros <= 3) {
      return {
        'hasOptimization': false,
        'text': formattedPrice,
      };
    }

    List<TextSpan> spans = [];

    spans.add(TextSpan(
      text: '$integerPart.',
      style: TextStyle(
        color: baseColor,
        fontSize: baseFontSize,
        fontWeight: baseFontWeight,
      ),
    ));

    spans.add(TextSpan(
      text: '0',
      style: TextStyle(
        color: baseColor,
        fontSize: baseFontSize,
        fontWeight: baseFontWeight,
      ),
    ));

    final subscriptCount = _subscriptNumbers[leadingZeros.toString()] ?? leadingZeros.toString();
    spans.add(TextSpan(
      text: subscriptCount,
      style: TextStyle(
        color: baseColor.withValues(alpha: 0.7),
        fontSize: baseFontSize * 0.8,
        fontWeight: baseFontWeight,
      ),
    ));

    final significantPart = decimalPart.substring(leadingZeros);
    if (significantPart.isNotEmpty) {
      spans.add(TextSpan(
        text: significantPart,
        style: TextStyle(
          color: baseColor,
          fontSize: baseFontSize,
          fontWeight: baseFontWeight,
        ),
      ));
    }

    return {
      'hasOptimization': true,
      'spans': spans,
    };
  }

  String _formatPrice() {
    if (widget.price.isNullOrEmpty() ||
        widget.price == "--" ||
        (!widget.enableShowZero && NumberUtils.isZero(widget.price))) {
      return '--';
    }

    // 先处理精度，使用 Decimal 来保持精度
    final precision = getPrecision();
    final decimal = Decimal.tryParse(widget.price!) ?? Decimal.zero;
    final formattedNumber = decimal.truncateTo(precision).toString();

    // 然后进行千分位格式化
    return NumberUtils.formatThousandSeparator(
      formattedNumber,
      decimalDigits: precision,
      symbol: (widget.needDollarSymbol == true) ? "\$" : '',
    );
  }

  int getPrecision() {
    final config = _decimalConfigService.queryByPairId(widget.pairId);
    if (widget.priceMode == PriceMode.price) {
      return config.priceDecimal;
    } else if (widget.priceMode == PriceMode.balance) {
      return config.balanceDecimal;
    }

    return DecimalConfigConstants.defaultPriceDecimal;
  }
}
