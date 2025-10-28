import 'package:flutter/cupertino.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'innovation_event.freezed.dart';

@freezed
abstract class InnovationEvent with _$InnovationEvent {
  const factory InnovationEvent.initialize({String? pairId, BuildContext? context, bool? isSheet}) = Initialize;

  const factory InnovationEvent.toggleDontShowAgainAlert() = ToggleDontShowAgainAlert;

  const factory InnovationEvent.closeDontShowAgainAlert() = ColseDontShowAgainAlert;

  const factory InnovationEvent.confirmDontShowAgainAlert() = ConfirmDontShowAgainAlert;
}
