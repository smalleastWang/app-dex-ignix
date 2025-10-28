// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'unrealized_pnl.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UnrealizedPnlResult {
  String get pnlWithPBefore;
  String get roiWithPBefore;
  String get pnlWithPClose;
  String get roiWithPClose;

  /// Create a copy of UnrealizedPnlResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UnrealizedPnlResultCopyWith<UnrealizedPnlResult> get copyWith =>
      _$UnrealizedPnlResultCopyWithImpl<UnrealizedPnlResult>(
          this as UnrealizedPnlResult, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UnrealizedPnlResult &&
            (identical(other.pnlWithPBefore, pnlWithPBefore) ||
                other.pnlWithPBefore == pnlWithPBefore) &&
            (identical(other.roiWithPBefore, roiWithPBefore) ||
                other.roiWithPBefore == roiWithPBefore) &&
            (identical(other.pnlWithPClose, pnlWithPClose) ||
                other.pnlWithPClose == pnlWithPClose) &&
            (identical(other.roiWithPClose, roiWithPClose) ||
                other.roiWithPClose == roiWithPClose));
  }

  @override
  int get hashCode => Object.hash(runtimeType, pnlWithPBefore, roiWithPBefore,
      pnlWithPClose, roiWithPClose);

  @override
  String toString() {
    return 'UnrealizedPnlResult(pnlWithPBefore: $pnlWithPBefore, roiWithPBefore: $roiWithPBefore, pnlWithPClose: $pnlWithPClose, roiWithPClose: $roiWithPClose)';
  }
}

/// @nodoc
abstract mixin class $UnrealizedPnlResultCopyWith<$Res> {
  factory $UnrealizedPnlResultCopyWith(
          UnrealizedPnlResult value, $Res Function(UnrealizedPnlResult) _then) =
      _$UnrealizedPnlResultCopyWithImpl;
  @useResult
  $Res call(
      {String pnlWithPBefore,
      String roiWithPBefore,
      String pnlWithPClose,
      String roiWithPClose});
}

/// @nodoc
class _$UnrealizedPnlResultCopyWithImpl<$Res>
    implements $UnrealizedPnlResultCopyWith<$Res> {
  _$UnrealizedPnlResultCopyWithImpl(this._self, this._then);

  final UnrealizedPnlResult _self;
  final $Res Function(UnrealizedPnlResult) _then;

  /// Create a copy of UnrealizedPnlResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pnlWithPBefore = null,
    Object? roiWithPBefore = null,
    Object? pnlWithPClose = null,
    Object? roiWithPClose = null,
  }) {
    return _then(_self.copyWith(
      pnlWithPBefore: null == pnlWithPBefore
          ? _self.pnlWithPBefore
          : pnlWithPBefore // ignore: cast_nullable_to_non_nullable
              as String,
      roiWithPBefore: null == roiWithPBefore
          ? _self.roiWithPBefore
          : roiWithPBefore // ignore: cast_nullable_to_non_nullable
              as String,
      pnlWithPClose: null == pnlWithPClose
          ? _self.pnlWithPClose
          : pnlWithPClose // ignore: cast_nullable_to_non_nullable
              as String,
      roiWithPClose: null == roiWithPClose
          ? _self.roiWithPClose
          : roiWithPClose // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _UnrealizedPnlResult implements UnrealizedPnlResult {
  const _UnrealizedPnlResult(
      {required this.pnlWithPBefore,
      required this.roiWithPBefore,
      required this.pnlWithPClose,
      required this.roiWithPClose});

  @override
  final String pnlWithPBefore;
  @override
  final String roiWithPBefore;
  @override
  final String pnlWithPClose;
  @override
  final String roiWithPClose;

  /// Create a copy of UnrealizedPnlResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UnrealizedPnlResultCopyWith<_UnrealizedPnlResult> get copyWith =>
      __$UnrealizedPnlResultCopyWithImpl<_UnrealizedPnlResult>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _UnrealizedPnlResult &&
            (identical(other.pnlWithPBefore, pnlWithPBefore) ||
                other.pnlWithPBefore == pnlWithPBefore) &&
            (identical(other.roiWithPBefore, roiWithPBefore) ||
                other.roiWithPBefore == roiWithPBefore) &&
            (identical(other.pnlWithPClose, pnlWithPClose) ||
                other.pnlWithPClose == pnlWithPClose) &&
            (identical(other.roiWithPClose, roiWithPClose) ||
                other.roiWithPClose == roiWithPClose));
  }

  @override
  int get hashCode => Object.hash(runtimeType, pnlWithPBefore, roiWithPBefore,
      pnlWithPClose, roiWithPClose);

  @override
  String toString() {
    return 'UnrealizedPnlResult(pnlWithPBefore: $pnlWithPBefore, roiWithPBefore: $roiWithPBefore, pnlWithPClose: $pnlWithPClose, roiWithPClose: $roiWithPClose)';
  }
}

/// @nodoc
abstract mixin class _$UnrealizedPnlResultCopyWith<$Res>
    implements $UnrealizedPnlResultCopyWith<$Res> {
  factory _$UnrealizedPnlResultCopyWith(_UnrealizedPnlResult value,
          $Res Function(_UnrealizedPnlResult) _then) =
      __$UnrealizedPnlResultCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String pnlWithPBefore,
      String roiWithPBefore,
      String pnlWithPClose,
      String roiWithPClose});
}

/// @nodoc
class __$UnrealizedPnlResultCopyWithImpl<$Res>
    implements _$UnrealizedPnlResultCopyWith<$Res> {
  __$UnrealizedPnlResultCopyWithImpl(this._self, this._then);

  final _UnrealizedPnlResult _self;
  final $Res Function(_UnrealizedPnlResult) _then;

  /// Create a copy of UnrealizedPnlResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? pnlWithPBefore = null,
    Object? roiWithPBefore = null,
    Object? pnlWithPClose = null,
    Object? roiWithPClose = null,
  }) {
    return _then(_UnrealizedPnlResult(
      pnlWithPBefore: null == pnlWithPBefore
          ? _self.pnlWithPBefore
          : pnlWithPBefore // ignore: cast_nullable_to_non_nullable
              as String,
      roiWithPBefore: null == roiWithPBefore
          ? _self.roiWithPBefore
          : roiWithPBefore // ignore: cast_nullable_to_non_nullable
              as String,
      pnlWithPClose: null == pnlWithPClose
          ? _self.pnlWithPClose
          : pnlWithPClose // ignore: cast_nullable_to_non_nullable
              as String,
      roiWithPClose: null == roiWithPClose
          ? _self.roiWithPClose
          : roiWithPClose // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
