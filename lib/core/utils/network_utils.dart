import 'package:iginx/core/di/injection_locator.dart';
import 'package:iginx/core/extensions/dynamic_ext.dart';
import 'package:iginx/data/base/base_response.dart';
import 'package:iginx/data/base/result_state.dart';
import 'package:iginx/domain/settings/usecase/get_language_use_case.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

Future<Either<Failure, T>> executeRequest<T>(Future<BaseResponse<T>> Function() request) async {
  try {
    return await _parseResponse(await request());
  } on DioException catch (e) {
    return Left(Failure.network(message: await _handleDioError(e)));
  } catch (e, stackTrace) {
    e.log();
    stackTrace.log();
    return Left(Failure.unknown(message: await NetworkUtils.getUnknowMessage()));
  }
}

Future<Either<Failure, T>> _parseResponse<T>(BaseResponse<T> response) async {
  if (response.errorNo == '200' || response.errorNo == null) {
    if (response.data != null) {
      return Right(response.data as T);
    } else {
      return Right(null as T);
    }
  } else {
    return Left(
      Failure.server(
        errno: response.errorNo,
        message: response.message ?? await NetworkUtils.getUnknowMessage(),
      ),
    );
  }
}

Future<String> _handleDioError(DioException e) async {
  return await NetworkUtils.getUnknowMessage();
}

class NetworkUtils {
  const NetworkUtils._();

  static Future<String> getUnknowMessage() async {
    final languageCode = await getIt<GetLanguageCodeUseCase>().call(params: null);
    String message = "Request failed. Please try again later.";
    if (languageCode == "zh") {
      message = "请求失败，请稍后重试";
    }
    return message;
  }
}
