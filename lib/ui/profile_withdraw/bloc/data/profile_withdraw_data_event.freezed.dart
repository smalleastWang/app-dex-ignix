// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_withdraw_data_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProfileWithdrawDataEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ProfileWithdrawDataEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProfileWithdrawDataEvent()';
  }
}

/// @nodoc
class $ProfileWithdrawDataEventCopyWith<$Res> {
  $ProfileWithdrawDataEventCopyWith(
      ProfileWithdrawDataEvent _, $Res Function(ProfileWithdrawDataEvent) __);
}

/// Adds pattern-matching-related methods to [ProfileWithdrawDataEvent].
extension ProfileWithdrawDataEventPatterns on ProfileWithdrawDataEvent {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(InitializeData value)? initialize,
    TResult Function(Upload value)? upload,
    TResult Function(UploadWithdrawParam value)? uploadWithdrawParam,
    TResult Function(SelectedOfCoinChain value)? selected,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case InitializeData() when initialize != null:
        return initialize(_that);
      case Upload() when upload != null:
        return upload(_that);
      case UploadWithdrawParam() when uploadWithdrawParam != null:
        return uploadWithdrawParam(_that);
      case SelectedOfCoinChain() when selected != null:
        return selected(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(InitializeData value) initialize,
    required TResult Function(Upload value) upload,
    required TResult Function(UploadWithdrawParam value) uploadWithdrawParam,
    required TResult Function(SelectedOfCoinChain value) selected,
  }) {
    final _that = this;
    switch (_that) {
      case InitializeData():
        return initialize(_that);
      case Upload():
        return upload(_that);
      case UploadWithdrawParam():
        return uploadWithdrawParam(_that);
      case SelectedOfCoinChain():
        return selected(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(InitializeData value)? initialize,
    TResult? Function(Upload value)? upload,
    TResult? Function(UploadWithdrawParam value)? uploadWithdrawParam,
    TResult? Function(SelectedOfCoinChain value)? selected,
  }) {
    final _that = this;
    switch (_that) {
      case InitializeData() when initialize != null:
        return initialize(_that);
      case Upload() when upload != null:
        return upload(_that);
      case UploadWithdrawParam() when uploadWithdrawParam != null:
        return uploadWithdrawParam(_that);
      case SelectedOfCoinChain() when selected != null:
        return selected(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String coinCode)? initialize,
    TResult Function(List<CoinChainItem> chainList)? upload,
    TResult Function(WithdrawData withdrawData)? uploadWithdrawParam,
    TResult Function(CoinChainItem coinChainItem)? selected,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case InitializeData() when initialize != null:
        return initialize(_that.coinCode);
      case Upload() when upload != null:
        return upload(_that.chainList);
      case UploadWithdrawParam() when uploadWithdrawParam != null:
        return uploadWithdrawParam(_that.withdrawData);
      case SelectedOfCoinChain() when selected != null:
        return selected(_that.coinChainItem);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String coinCode) initialize,
    required TResult Function(List<CoinChainItem> chainList) upload,
    required TResult Function(WithdrawData withdrawData) uploadWithdrawParam,
    required TResult Function(CoinChainItem coinChainItem) selected,
  }) {
    final _that = this;
    switch (_that) {
      case InitializeData():
        return initialize(_that.coinCode);
      case Upload():
        return upload(_that.chainList);
      case UploadWithdrawParam():
        return uploadWithdrawParam(_that.withdrawData);
      case SelectedOfCoinChain():
        return selected(_that.coinChainItem);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String coinCode)? initialize,
    TResult? Function(List<CoinChainItem> chainList)? upload,
    TResult? Function(WithdrawData withdrawData)? uploadWithdrawParam,
    TResult? Function(CoinChainItem coinChainItem)? selected,
  }) {
    final _that = this;
    switch (_that) {
      case InitializeData() when initialize != null:
        return initialize(_that.coinCode);
      case Upload() when upload != null:
        return upload(_that.chainList);
      case UploadWithdrawParam() when uploadWithdrawParam != null:
        return uploadWithdrawParam(_that.withdrawData);
      case SelectedOfCoinChain() when selected != null:
        return selected(_that.coinChainItem);
      case _:
        return null;
    }
  }
}

/// @nodoc

class InitializeData implements ProfileWithdrawDataEvent {
  const InitializeData({required this.coinCode});

  final String coinCode;

  /// Create a copy of ProfileWithdrawDataEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $InitializeDataCopyWith<InitializeData> get copyWith =>
      _$InitializeDataCopyWithImpl<InitializeData>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is InitializeData &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode));
  }

  @override
  int get hashCode => Object.hash(runtimeType, coinCode);

  @override
  String toString() {
    return 'ProfileWithdrawDataEvent.initialize(coinCode: $coinCode)';
  }
}

/// @nodoc
abstract mixin class $InitializeDataCopyWith<$Res>
    implements $ProfileWithdrawDataEventCopyWith<$Res> {
  factory $InitializeDataCopyWith(
          InitializeData value, $Res Function(InitializeData) _then) =
      _$InitializeDataCopyWithImpl;
  @useResult
  $Res call({String coinCode});
}

/// @nodoc
class _$InitializeDataCopyWithImpl<$Res>
    implements $InitializeDataCopyWith<$Res> {
  _$InitializeDataCopyWithImpl(this._self, this._then);

  final InitializeData _self;
  final $Res Function(InitializeData) _then;

  /// Create a copy of ProfileWithdrawDataEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? coinCode = null,
  }) {
    return _then(InitializeData(
      coinCode: null == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class Upload implements ProfileWithdrawDataEvent {
  const Upload({required final List<CoinChainItem> chainList})
      : _chainList = chainList;

  final List<CoinChainItem> _chainList;
  List<CoinChainItem> get chainList {
    if (_chainList is EqualUnmodifiableListView) return _chainList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_chainList);
  }

  /// Create a copy of ProfileWithdrawDataEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UploadCopyWith<Upload> get copyWith =>
      _$UploadCopyWithImpl<Upload>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Upload &&
            const DeepCollectionEquality()
                .equals(other._chainList, _chainList));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_chainList));

  @override
  String toString() {
    return 'ProfileWithdrawDataEvent.upload(chainList: $chainList)';
  }
}

/// @nodoc
abstract mixin class $UploadCopyWith<$Res>
    implements $ProfileWithdrawDataEventCopyWith<$Res> {
  factory $UploadCopyWith(Upload value, $Res Function(Upload) _then) =
      _$UploadCopyWithImpl;
  @useResult
  $Res call({List<CoinChainItem> chainList});
}

/// @nodoc
class _$UploadCopyWithImpl<$Res> implements $UploadCopyWith<$Res> {
  _$UploadCopyWithImpl(this._self, this._then);

  final Upload _self;
  final $Res Function(Upload) _then;

  /// Create a copy of ProfileWithdrawDataEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? chainList = null,
  }) {
    return _then(Upload(
      chainList: null == chainList
          ? _self._chainList
          : chainList // ignore: cast_nullable_to_non_nullable
              as List<CoinChainItem>,
    ));
  }
}

/// @nodoc

class UploadWithdrawParam implements ProfileWithdrawDataEvent {
  const UploadWithdrawParam({required this.withdrawData});

  final WithdrawData withdrawData;

  /// Create a copy of ProfileWithdrawDataEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UploadWithdrawParamCopyWith<UploadWithdrawParam> get copyWith =>
      _$UploadWithdrawParamCopyWithImpl<UploadWithdrawParam>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UploadWithdrawParam &&
            (identical(other.withdrawData, withdrawData) ||
                other.withdrawData == withdrawData));
  }

  @override
  int get hashCode => Object.hash(runtimeType, withdrawData);

  @override
  String toString() {
    return 'ProfileWithdrawDataEvent.uploadWithdrawParam(withdrawData: $withdrawData)';
  }
}

/// @nodoc
abstract mixin class $UploadWithdrawParamCopyWith<$Res>
    implements $ProfileWithdrawDataEventCopyWith<$Res> {
  factory $UploadWithdrawParamCopyWith(
          UploadWithdrawParam value, $Res Function(UploadWithdrawParam) _then) =
      _$UploadWithdrawParamCopyWithImpl;
  @useResult
  $Res call({WithdrawData withdrawData});

  $WithdrawDataCopyWith<$Res> get withdrawData;
}

/// @nodoc
class _$UploadWithdrawParamCopyWithImpl<$Res>
    implements $UploadWithdrawParamCopyWith<$Res> {
  _$UploadWithdrawParamCopyWithImpl(this._self, this._then);

  final UploadWithdrawParam _self;
  final $Res Function(UploadWithdrawParam) _then;

  /// Create a copy of ProfileWithdrawDataEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? withdrawData = null,
  }) {
    return _then(UploadWithdrawParam(
      withdrawData: null == withdrawData
          ? _self.withdrawData
          : withdrawData // ignore: cast_nullable_to_non_nullable
              as WithdrawData,
    ));
  }

  /// Create a copy of ProfileWithdrawDataEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $WithdrawDataCopyWith<$Res> get withdrawData {
    return $WithdrawDataCopyWith<$Res>(_self.withdrawData, (value) {
      return _then(_self.copyWith(withdrawData: value));
    });
  }
}

/// @nodoc

class SelectedOfCoinChain implements ProfileWithdrawDataEvent {
  const SelectedOfCoinChain({required this.coinChainItem});

  final CoinChainItem coinChainItem;

  /// Create a copy of ProfileWithdrawDataEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SelectedOfCoinChainCopyWith<SelectedOfCoinChain> get copyWith =>
      _$SelectedOfCoinChainCopyWithImpl<SelectedOfCoinChain>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SelectedOfCoinChain &&
            (identical(other.coinChainItem, coinChainItem) ||
                other.coinChainItem == coinChainItem));
  }

  @override
  int get hashCode => Object.hash(runtimeType, coinChainItem);

  @override
  String toString() {
    return 'ProfileWithdrawDataEvent.selected(coinChainItem: $coinChainItem)';
  }
}

/// @nodoc
abstract mixin class $SelectedOfCoinChainCopyWith<$Res>
    implements $ProfileWithdrawDataEventCopyWith<$Res> {
  factory $SelectedOfCoinChainCopyWith(
          SelectedOfCoinChain value, $Res Function(SelectedOfCoinChain) _then) =
      _$SelectedOfCoinChainCopyWithImpl;
  @useResult
  $Res call({CoinChainItem coinChainItem});

  $CoinChainItemCopyWith<$Res> get coinChainItem;
}

/// @nodoc
class _$SelectedOfCoinChainCopyWithImpl<$Res>
    implements $SelectedOfCoinChainCopyWith<$Res> {
  _$SelectedOfCoinChainCopyWithImpl(this._self, this._then);

  final SelectedOfCoinChain _self;
  final $Res Function(SelectedOfCoinChain) _then;

  /// Create a copy of ProfileWithdrawDataEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? coinChainItem = null,
  }) {
    return _then(SelectedOfCoinChain(
      coinChainItem: null == coinChainItem
          ? _self.coinChainItem
          : coinChainItem // ignore: cast_nullable_to_non_nullable
              as CoinChainItem,
    ));
  }

  /// Create a copy of ProfileWithdrawDataEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CoinChainItemCopyWith<$Res> get coinChainItem {
    return $CoinChainItemCopyWith<$Res>(_self.coinChainItem, (value) {
      return _then(_self.copyWith(coinChainItem: value));
    });
  }
}

// dart format on
