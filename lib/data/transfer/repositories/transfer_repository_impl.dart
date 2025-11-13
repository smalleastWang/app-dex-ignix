import 'package:iginx/core/local_storage/preference_helper.dart';
import 'package:iginx/core/utils/network_utils.dart';
import 'package:iginx/data/base/list_response.dart';
import 'package:iginx/data/base/result_state.dart';
import 'package:iginx/data/transfer/sources/transfer_api_service.dart';
import 'package:iginx/domain/transfer/entities/coin_chain_item.dart';
import 'package:iginx/domain/transfer/entities/deposit_wallet_item.dart';
import 'package:iginx/domain/transfer/entities/public_coin_item.dart';
import 'package:iginx/domain/transfer/entities/withdraw_data.dart';
import 'package:iginx/domain/transfer/repositories/transfer_repository.dart';
import 'package:iginx/domain/transfer/req/deposit_submit_req.dart';
import 'package:iginx/domain/transfer/req/transfer_action_type.dart';
import 'package:iginx/domain/transfer/req/transfer_req.dart';
import 'package:iginx/domain/transfer/req/withdraw_submit_req.dart';
import 'package:iginx/domain/user/entities/position_item.dart';
import 'package:dartz/dartz.dart';

class TransferRepositoryImpl implements TransferRepository {
  final TransferApiService _apiService;

  TransferRepositoryImpl({
    required PreferenceHelper helper,
    required TransferApiService apiService,
  }) : _apiService = apiService;

  @override
  Future<Either<Failure, ListResponse<PositionItem>>> getAccountPositionList() {
    return executeRequest(() => _apiService.getAccountPositionList());
  }

  @override
  Future<Either<Failure, WithdrawData>> getWithdrawParam({required String tokenSymbol}) {
    return executeRequest(() => _apiService.getWithdrawParam(tokenSymbol: tokenSymbol));
  }

  @override
  Future<Either<Failure, void>> withdrawSubmit({required WithdrawSubmitReq withdrawSubmitReq}) async {
    return executeRequest(() => _apiService.withdrawSubmit(withdrawSubmitReq: withdrawSubmitReq));
  }

  @override
  Future<Either<Failure, List<CoinChainItem>>> getCoinChainList(
      {required TransferActionType action, required String coinCode}) {
    return executeRequest(() =>
        _apiService.getCoinChainList(action: action == TransferActionType.deposit ? "1" : "2", coinCode: coinCode));
  }

  @override
  Future<Either<Failure, List<PublicCoinItem>>> getPublicCoinList({required TransferActionType action}) {
    return executeRequest(
        () => _apiService.getPublicCoinList(action: action == TransferActionType.deposit ? "1" : "2"));
  }

  @override
  Future<Either<Failure, ListResponse<DepositWalletItem>>> depositSubmit({required DepositSubmitReq depositSubmitReq}) {
    return executeRequest(() => _apiService.depositSubmit(depositSubmitReq: depositSubmitReq));
  }

  @override
  Future<Either<Failure, void>> withdrawOfInternalSubmit({required TransferReq transferReq}) async {
    return executeRequest(() => _apiService.withdrawOfInternalSubmit(transferReq: transferReq));
  }
}
