import 'package:freezed_annotation/freezed_annotation.dart';

part 'result_state.freezed.dart';

@freezed
abstract class Failure with _$Failure {
  const factory Failure.server({String? errno, required String message}) = ServerFailure;

  const factory Failure.network({required String message}) = NetworkFailure;

  const factory Failure.unknown({required String message}) = UnknownFailure;
}
