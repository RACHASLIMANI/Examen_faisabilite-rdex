// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SyncRunState {
  bool get isRunning;
  int get done;
  int get total;
  List<SyncRunRecord> get history;

  /// Create a copy of SyncRunState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SyncRunStateCopyWith<SyncRunState> get copyWith =>
      _$SyncRunStateCopyWithImpl<SyncRunState>(
          this as SyncRunState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SyncRunState &&
            (identical(other.isRunning, isRunning) ||
                other.isRunning == isRunning) &&
            (identical(other.done, done) || other.done == done) &&
            (identical(other.total, total) || other.total == total) &&
            const DeepCollectionEquality().equals(other.history, history));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isRunning, done, total,
      const DeepCollectionEquality().hash(history));

  @override
  String toString() {
    return 'SyncRunState(isRunning: $isRunning, done: $done, total: $total, history: $history)';
  }
}

/// @nodoc
abstract mixin class $SyncRunStateCopyWith<$Res> {
  factory $SyncRunStateCopyWith(
          SyncRunState value, $Res Function(SyncRunState) _then) =
      _$SyncRunStateCopyWithImpl;
  @useResult
  $Res call({bool isRunning, int done, int total, List<SyncRunRecord> history});
}

/// @nodoc
class _$SyncRunStateCopyWithImpl<$Res> implements $SyncRunStateCopyWith<$Res> {
  _$SyncRunStateCopyWithImpl(this._self, this._then);

  final SyncRunState _self;
  final $Res Function(SyncRunState) _then;

  /// Create a copy of SyncRunState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isRunning = null,
    Object? done = null,
    Object? total = null,
    Object? history = null,
  }) {
    return _then(_self.copyWith(
      isRunning: null == isRunning
          ? _self.isRunning
          : isRunning // ignore: cast_nullable_to_non_nullable
              as bool,
      done: null == done
          ? _self.done
          : done // ignore: cast_nullable_to_non_nullable
              as int,
      total: null == total
          ? _self.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      history: null == history
          ? _self.history
          : history // ignore: cast_nullable_to_non_nullable
              as List<SyncRunRecord>,
    ));
  }
}

/// Adds pattern-matching-related methods to [SyncRunState].
extension SyncRunStatePatterns on SyncRunState {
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
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_SyncRunState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SyncRunState() when $default != null:
        return $default(_that);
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
  TResult map<TResult extends Object?>(
    TResult Function(_SyncRunState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SyncRunState():
        return $default(_that);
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
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_SyncRunState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SyncRunState() when $default != null:
        return $default(_that);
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
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            bool isRunning, int done, int total, List<SyncRunRecord> history)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SyncRunState() when $default != null:
        return $default(
            _that.isRunning, _that.done, _that.total, _that.history);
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
  TResult when<TResult extends Object?>(
    TResult Function(
            bool isRunning, int done, int total, List<SyncRunRecord> history)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SyncRunState():
        return $default(
            _that.isRunning, _that.done, _that.total, _that.history);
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
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            bool isRunning, int done, int total, List<SyncRunRecord> history)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SyncRunState() when $default != null:
        return $default(
            _that.isRunning, _that.done, _that.total, _that.history);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _SyncRunState implements SyncRunState {
  const _SyncRunState(
      {this.isRunning = false,
      this.done = 0,
      this.total = 0,
      final List<SyncRunRecord> history = const <SyncRunRecord>[]})
      : _history = history;

  @override
  @JsonKey()
  final bool isRunning;
  @override
  @JsonKey()
  final int done;
  @override
  @JsonKey()
  final int total;
  final List<SyncRunRecord> _history;
  @override
  @JsonKey()
  List<SyncRunRecord> get history {
    if (_history is EqualUnmodifiableListView) return _history;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_history);
  }

  /// Create a copy of SyncRunState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SyncRunStateCopyWith<_SyncRunState> get copyWith =>
      __$SyncRunStateCopyWithImpl<_SyncRunState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SyncRunState &&
            (identical(other.isRunning, isRunning) ||
                other.isRunning == isRunning) &&
            (identical(other.done, done) || other.done == done) &&
            (identical(other.total, total) || other.total == total) &&
            const DeepCollectionEquality().equals(other._history, _history));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isRunning, done, total,
      const DeepCollectionEquality().hash(_history));

  @override
  String toString() {
    return 'SyncRunState(isRunning: $isRunning, done: $done, total: $total, history: $history)';
  }
}

/// @nodoc
abstract mixin class _$SyncRunStateCopyWith<$Res>
    implements $SyncRunStateCopyWith<$Res> {
  factory _$SyncRunStateCopyWith(
          _SyncRunState value, $Res Function(_SyncRunState) _then) =
      __$SyncRunStateCopyWithImpl;
  @override
  @useResult
  $Res call({bool isRunning, int done, int total, List<SyncRunRecord> history});
}

/// @nodoc
class __$SyncRunStateCopyWithImpl<$Res>
    implements _$SyncRunStateCopyWith<$Res> {
  __$SyncRunStateCopyWithImpl(this._self, this._then);

  final _SyncRunState _self;
  final $Res Function(_SyncRunState) _then;

  /// Create a copy of SyncRunState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isRunning = null,
    Object? done = null,
    Object? total = null,
    Object? history = null,
  }) {
    return _then(_SyncRunState(
      isRunning: null == isRunning
          ? _self.isRunning
          : isRunning // ignore: cast_nullable_to_non_nullable
              as bool,
      done: null == done
          ? _self.done
          : done // ignore: cast_nullable_to_non_nullable
              as int,
      total: null == total
          ? _self.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      history: null == history
          ? _self._history
          : history // ignore: cast_nullable_to_non_nullable
              as List<SyncRunRecord>,
    ));
  }
}

// dart format on
