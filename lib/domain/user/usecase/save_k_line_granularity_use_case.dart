import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/domain/user/repositories/user_repository.dart';

class SaveKLineGranularityUseCase extends UseCase<void, String> {
  final UserRepository userRepository;

  SaveKLineGranularityUseCase(this.userRepository);

  @override
  Future<void> call({required String params}) async {
    return await userRepository.saveKLineGranularity(params);
  }
}
