import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/domain/user/repositories/user_repository.dart';

class GetKLineMainIndicatorUseCase extends UseCase<String?, void> {
  final UserRepository userRepository;

  GetKLineMainIndicatorUseCase(this.userRepository);

  @override
  Future<String?> call({required void params}) async {
    return await userRepository.getKLineMainIndicator();
  }
}
