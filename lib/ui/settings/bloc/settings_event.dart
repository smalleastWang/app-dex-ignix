import 'package:iginx/ui/settings/bloc/account_bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'settings_event.freezed.dart';

@freezed
abstract class SettingsEvent with _$SettingsEvent {
  const factory SettingsEvent.getVersionInfo() = GetVersionInfo;

  const factory SettingsEvent.initialUserName() = InitialUserName;

  const factory SettingsEvent.validateUserName({
    required String userName,
    required String emptyUserNameMessage,
    required String invalidUserNameMessage,
  }) = ValidateUserName;

  const factory SettingsEvent.editUserName(String nickName, BuildContext context, AccountBloc bloc) = EditUserName;

  const factory SettingsEvent.logout(AccountBloc bloc) = LogOut;
}
