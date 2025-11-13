import 'package:iginx/domain/settings/usecase/get_network_latency_reminder_status_use_case.dart';
import 'package:iginx/domain/settings/usecase/save_network_latency_reminder_state_use_case.dart';
import 'package:iginx/ui/common/bloc/network_latency/network_latency_event.dart';
import 'package:iginx/ui/common/bloc/network_latency/network_latency_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NetworkLatencyBloc extends Bloc<NetworkLatencyEvent, NetworkLatencyState> {
  final GetNetworkLatencyReminderStatusUseCase _getNetworkLatencyReminderStatusUseCase;
  final SaveNetworkLatencyReminderStatusUseCase _saveNetworkLatencyReminderStatusUseCase;

  DateTime? _lastDialogTime;
  final DateTime _appLaunchTime = DateTime.now();

  NetworkLatencyBloc(
    this._getNetworkLatencyReminderStatusUseCase,
    this._saveNetworkLatencyReminderStatusUseCase,
  ) : super(const NetworkLatencyState()) {
    on<LatencyTooHigh>(_onLatencyTooHigh);
    on<StartMonitoring>(_onStartMonitoring);
    on<StopMonitoring>(_onStopMonitoring);
    on<UpdateLastCloseDialogTime>(_onUpdateLastCloseDialogTime);
    on<ManualTriggerLatencyTooHigh>(_onManualTriggerLatencyTooHigh);
    on<ToggleSwitchReminder>(_onToggleSwitchReminder);
  }

  void _onLatencyTooHigh(LatencyTooHigh event, Emitter<NetworkLatencyState> emit) {
    if (!state.isStartMonitoring) return;

    final now = DateTime.now();

    // 如果 app 启动时间小于10秒，则不显示弹窗
    if (now.difference(_appLaunchTime) < const Duration(seconds: 10)) return;

    final shouldShow = _lastDialogTime == null || now.difference(_lastDialogTime!) > const Duration(minutes: 5);

    if (shouldShow) {
      emit(state.copyWith(lastLatency: event.latency, shouldShowDialog: true));
    }
  }

  void _onStartMonitoring(StartMonitoring event, Emitter<NetworkLatencyState> emit) async {
    final isNetworkLatencyReminderStatus = await _getNetworkLatencyReminderStatusUseCase.call(params: null);
    emit(state.copyWith(isStartMonitoring: true, switchReminder: isNetworkLatencyReminderStatus));
  }

  void _onStopMonitoring(StopMonitoring event, Emitter<NetworkLatencyState> emit) {
    emit(state.copyWith(isStartMonitoring: false));
  }

  void _onUpdateLastCloseDialogTime(UpdateLastCloseDialogTime event, Emitter<NetworkLatencyState> emit) {
    _lastDialogTime = event.time;
  }

  void _onManualTriggerLatencyTooHigh(ManualTriggerLatencyTooHigh event, Emitter<NetworkLatencyState> emit) {
    emit(state.copyWith(shouldShowDialog: true, lastLatency: event.latency ?? const Duration(seconds: 10_000)));
  }

  void _onToggleSwitchReminder(ToggleSwitchReminder event, Emitter<NetworkLatencyState> emit) async {
    final isNetworkLatencyReminderStatus = await _getNetworkLatencyReminderStatusUseCase.call(params: null);
    emit(state.copyWith(switchReminder: !isNetworkLatencyReminderStatus));
    await _saveNetworkLatencyReminderStatusUseCase.call(params: !isNetworkLatencyReminderStatus);
  }
}
