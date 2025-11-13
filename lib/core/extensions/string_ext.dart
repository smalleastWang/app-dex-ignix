import 'dart:convert';

import 'package:iginx/core/extensions/dynamic_ext.dart';
import 'package:iginx/ui/common/shared/ui_text.dart';
import 'package:flutter/material.dart';
import 'package:talker/talker.dart';

extension StringSafeNullExt on String? {
  String ifNullOrEmpty(String defaultValue) {
    if (this == null) {
      return defaultValue;
    } else if (this!.isEmpty) {
      return defaultValue;
    } else {
      return this!;
    }
  }

  String ifNullOrEmptyToElse({required String defaultValue, required String elseValue}) {
    if (isNullOrEmpty()) {
      return defaultValue;
    } else {
      return elseValue;
    }
  }

  bool isNullOrEmpty() {
    return this?.isEmpty ?? true;
  }

  bool isNotEmpty() {
    return this?.isNotEmpty ?? false;
  }

  String ifNullOrZero(String defaultValue) {
    if (this == null || this == "0") {
      return defaultValue;
    } else {
      return this!;
    }
  }

  String? ifNullOrZeroToNull() {
    if (this == null || (this?.isEmpty == true) || this == "0") {
      return null;
    } else {
      return this;
    }
  }

  Widget toText(
    Color color,
    double fontSize, {
    FontWeight fontWeight = FontWeight.w400,
    double height = 1,
    double letterSpacing = 0,
    TextAlign textAlign = TextAlign.center,
    int? maxLines = 1,
    bool isUnderline = false,
    TextOverflow? overflow,
  }) {
    if (this == null) {
      return SizedBox.shrink();
    }

    return UiText.text(
      this!,
      color,
      fontSize,
      fontWeight: fontWeight,
      height: height,
      letterSpacing: letterSpacing,
      textAlign: textAlign,
      maxLines: maxLines,
      isUnderline: isUnderline,
      overflow: overflow,
    );
  }

  Widget toText2(
    TextStyle style, {
    TextAlign? textAlign,
    TextOverflow? overflow,
  }) {
    if (this == null) {
      "toText2() is null".log(level: LogLevel.error);
      return SizedBox.shrink();
    }

    return Text(
      this!,
      style: style,
      textAlign: textAlign,
      overflow: overflow,
    );
  }
}

extension StringExt on String {
  Map<K, V> jsonToMap<K, V>({
    required K Function(V) keyExtractor,
    required V Function(Map<String, dynamic>) valueMapper,
  }) {
    final dynamic decoded = jsonDecode(this);
    final List<dynamic> jsonList = decoded is List ? decoded : [decoded];
    return {
      for (var item in jsonList) keyExtractor(valueMapper(item as Map<String, dynamic>)): valueMapper(item),
    };
  }
}
