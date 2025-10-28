import 'package:flutter_bloc/flutter_bloc.dart';

import 'loading_event.dart';
import 'loading_state.dart';

class LoadingBloc extends Bloc<LoadingEvent, LoadingState> {
  LoadingBloc() : super(LoadingState.initial()) {
    on<ShowLoading>(_onShowLoading);
    on<DismissLoading>(_onDismissLoading);
  }

  void _onShowLoading(ShowLoading event, Emitter<LoadingState> emit) {
    emit(LoadingState.showedLoading(message: event.message));
  }

  void _onDismissLoading(DismissLoading event, Emitter<LoadingState> emit) {
    emit(LoadingState.dismissedLoading());
  }
}
