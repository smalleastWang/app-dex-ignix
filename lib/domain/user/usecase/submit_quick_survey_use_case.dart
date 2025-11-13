import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/data/base/result_state.dart';
import 'package:iginx/domain/user/repositories/user_repository.dart';
import 'package:iginx/domain/user/req/quick_survey_answer.dart';
import 'package:iginx/domain/user/req/submit_quick_survey_request.dart';
import 'package:dartz/dartz.dart';

class SubmitQuickSurveyUseCase implements UseCase<Either<Failure, void>, List<QuickSurveyAnswer>> {
  final UserRepository repository;

  SubmitQuickSurveyUseCase(this.repository);

  @override
  FutureOr<Either<Failure, void>> call({required List<QuickSurveyAnswer> params}) async {
    return repository.submitQuickSurvey(
      params: SubmitQuickSurveyRequest(
        accountId: await repository.getAccountId() ?? "",
        answers: params,
      ),
    );
  }
}
