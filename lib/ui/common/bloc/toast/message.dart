import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'message.freezed.dart';

@freezed
abstract class Message with _$Message {
  const factory Message({
    BaseMessageType? type,
    bool? isError,
    List<dynamic>? extra,
  }) = _Message;
}

abstract class BaseMessageType {
  String getMessageFromType(BuildContext context, {List<dynamic>? extra});
}
