// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'public_trade_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PublicTradeEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is PublicTradeEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PublicTradeEvent()';
  }
}

/// @nodoc
class $PublicTradeEventCopyWith<$Res> {
  $PublicTradeEventCopyWith(
      PublicTradeEvent _, $Res Function(PublicTradeEvent) __);
}

/// @nodoc

class Initialize implements PublicTradeEvent {
  const Initialize();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is Initialize);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PublicTradeEvent.initialize()';
  }
}

/// @nodoc

class PublicTradeUpdated implements PublicTradeEvent {
  const PublicTradeUpdated(final List<PublicTradeItem> trades)
      : _trades = trades;

  final List<PublicTradeItem> _trades;
  List<PublicTradeItem> get trades {
    if (_trades is EqualUnmodifiableListView) return _trades;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_trades);
  }

  /// Create a copy of PublicTradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PublicTradeUpdatedCopyWith<PublicTradeUpdated> get copyWith =>
      _$PublicTradeUpdatedCopyWithImpl<PublicTradeUpdated>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PublicTradeUpdated &&
            const DeepCollectionEquality().equals(other._trades, _trades));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_trades));

  @override
  String toString() {
    return 'PublicTradeEvent.publicTradeUpdated(trades: $trades)';
  }
}

/// @nodoc
abstract mixin class $PublicTradeUpdatedCopyWith<$Res>
    implements $PublicTradeEventCopyWith<$Res> {
  factory $PublicTradeUpdatedCopyWith(
          PublicTradeUpdated value, $Res Function(PublicTradeUpdated) _then) =
      _$PublicTradeUpdatedCopyWithImpl;
  @useResult
  $Res call({List<PublicTradeItem> trades});
}

/// @nodoc
class _$PublicTradeUpdatedCopyWithImpl<$Res>
    implements $PublicTradeUpdatedCopyWith<$Res> {
  _$PublicTradeUpdatedCopyWithImpl(this._self, this._then);

  final PublicTradeUpdated _self;
  final $Res Function(PublicTradeUpdated) _then;

  /// Create a copy of PublicTradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? trades = null,
  }) {
    return _then(PublicTradeUpdated(
      null == trades
          ? _self._trades
          : trades // ignore: cast_nullable_to_non_nullable
              as List<PublicTradeItem>,
    ));
  }
}

/// @nodoc

class ReloadPublicTrade implements PublicTradeEvent {
  const ReloadPublicTrade();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ReloadPublicTrade);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PublicTradeEvent.reloadPublicTrade()';
  }
}

// dart format on
