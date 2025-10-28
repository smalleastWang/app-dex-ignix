import 'dart:async';

import 'package:Surf/data/base/result_state.dart';
import 'package:Surf/domain/market/entities/k_line_item.dart';
import 'package:dartz/dartz.dart';

abstract class MarketRepository {
  Future<Either<Failure, List<KLineItem>>> getKLineData({
    required String pairId,
    required String granularity,
  });
}
