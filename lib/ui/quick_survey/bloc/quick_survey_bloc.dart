import 'dart:async';

import 'package:ignix/domain/user/req/quick_survey_answer.dart';
import 'package:ignix/domain/user/usecase/submit_quick_survey_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'quick_survey_event.dart';
import 'quick_survey_state.dart';

class QuickSurveyBloc extends Bloc<QuickSurveyEvent, QuickSurveyState> {
  final SubmitQuickSurveyUseCase _submitQuickSurveyUseCase;

  QuickSurveyBloc(
    this._submitQuickSurveyUseCase,
  ) : super(QuickSurveyState()) {
    on<InitializeQuickSurvey>(_onInitializeQuickSurvey);
    on<ValidateQ1>(_onValidateQ1);
    on<ValidateQ2>(_onValidateQ2);
    on<ValidateQ3>(_onValidateQ3);
    on<Validate>(_onValidate);
    on<Submit>(_onSubmit);
  }

  Future<void> _onInitializeQuickSurvey(InitializeQuickSurvey event, Emitter<QuickSurveyState> emit) async {}

  Future<void> _onValidateQ1(ValidateQ1 event, Emitter<QuickSurveyState> emit) async {
    emit(state.copyWith(q1: event.q1, other: event.other ?? ""));
    add(QuickSurveyEvent.validate());
  }

  Future<void> _onValidateQ2(ValidateQ2 event, Emitter<QuickSurveyState> emit) async {
    emit(state.copyWith(q2: event.q2));
    add(QuickSurveyEvent.validate());
  }

  Future<void> _onValidateQ3(ValidateQ3 event, Emitter<QuickSurveyState> emit) async {
    emit(state.copyWith(q3: event.q3));
    add(QuickSurveyEvent.validate());
  }

  void _onValidate(Validate event, Emitter<QuickSurveyState> emit) {
    final q1 = state.q1.trim();
    final q2 = state.q2.trim();
    final q3 = state.q3.trim();

    // if (q1.isEmpty || (q1 == "Others" && q1Other.isEmpty) || q2.isEmpty || q3.isEmpty) {
    if (q1.isEmpty || q2.isEmpty || q3.isEmpty) {
      emit(state.copyWith(isFormValid: false));
    } else {
      emit(state.copyWith(isFormValid: true));
    }
  }

  Future<void> _onSubmit(Submit event, Emitter<QuickSurveyState> emit) async {
    emit(state.copyWith(failureMessage: null));

    QuickSurveyAnswer q1 = QuickSurveyAnswer(question: "survey_q1", answerKey: state.q1, answerRemark: state.other);
    QuickSurveyAnswer q2 = QuickSurveyAnswer(question: "survey_q2", answerKey: state.q2);
    QuickSurveyAnswer q3 = QuickSurveyAnswer(question: "survey_q3", answerKey: "A", answerRemark: state.q3);

    final resp = await _submitQuickSurveyUseCase.call(params: [q1, q2, q3]);
    resp.fold(
      (failure) => emit(state.copyWith(failureMessage: failure.message)),
      (success) => emit(state.copyWith(hasSubmitSuc: true, failureMessage: null)),
    );
  }
}
