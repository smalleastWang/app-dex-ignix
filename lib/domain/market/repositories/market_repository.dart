import 'dart:async';

import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/domain/market/entities/k_line_item.dart';
import 'package:dartz/dartz.dart';

abstract class MarketRepository {
  Future<Either<Failure, List<KLineItem>>> getKLineData({
    required String pairId,
    required String granularity,
  });
}
