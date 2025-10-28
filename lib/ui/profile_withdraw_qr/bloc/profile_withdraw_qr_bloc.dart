import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:permission_handler/permission_handler.dart';

import 'profile_withdraw_qr_event.dart';
import 'profile_withdraw_qr_state.dart';

class ProfileWithdrawQrBloc extends Bloc<ProfileWithdrawQrEvent, ProfileWithdrawQrState> {
  ProfileWithdrawQrBloc() : super(ProfileWithdrawQrState.initial()) {

    on<UploadCameraPermission>(_onRequestCameraPermission);
    add(UploadCameraPermission());
  }

  Future<void> _onRequestCameraPermission(UploadCameraPermission event, Emitter<ProfileWithdrawQrState> emit) async {
    PermissionStatus permission = await Permission.camera.status;
    if (permission.isPermanentlyDenied) {
      // openAppSettings();
      emit(PermanentlyDenied());
    } else if (permission.isGranted) {
      emit(Granted());
    } else if (permission.isDenied) {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        PermissionStatus status = await Permission.camera.request();
        if (status.isGranted) {
          emit(Granted());
        } else if (status.isPermanentlyDenied) {
          emit(PermanentlyDenied());
        } else {
          emit(Denied());
        }
      });
    }
  }
}
