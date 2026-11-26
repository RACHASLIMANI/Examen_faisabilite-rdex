// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync_overview.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SyncRunRecord {
  DateTime get finishedAt;
  int get sent;
  int get failed;

  /// True for demo runs (in-memory server simulation).
  bool get simulated;

  /// Message key when the run stopped early (offline, session expired…).
  String? get stoppedBy;

  /// (report label, message) of each failed item.
  List<(String, String)> get errors;

  /// Create a copy of SyncRunRecord
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SyncRunRecordCopyWith<SyncRunRecord> get copyWith =>
      _$SyncRunRecordCopyWithImpl<SyncRunRecord>(
          this as SyncRunRecord, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SyncRunRecord &&
            (identical(other.finishedAt, finishedAt) ||
                other.finishedAt == finishedAt) &&
            (identical(other.sent, sent) || other.sent == sent) &&
            (identical(other.failed, failed) || other.failed == failed) &&
            (identical(other.simulated, simulated) ||
                other.simulated == simulated) &&
            (identical(other.stoppedBy, stoppedBy) ||
                other.stoppedBy == stoppedBy) &&
            const DeepCollectionEquality().equals(other.errors, errors));
  }

  @override
  int get hashCode => Object.hash(runtimeType, finishedAt, sent, failed,
      simulated, stoppedBy, const DeepCollectionEquality().hash(errors));

  @override
  String toString() {
    return 'SyncRunRecord(finishedAt: $finishedAt, sent: $sent, failed: $failed, simulated: $simulated, stoppedBy: $stoppedBy, errors: $errors)';
  }
}

/// @nodoc
abstract mixin class $SyncRunRecordCopyWith<$Res> {
  factory $SyncRunRecordCopyWith(
          SyncRunRecord value, $Res Function(SyncRunRecord) _then) =
      _$SyncRunRecordCopyWithImpl;
  @useResult
  $Res call(
      {DateTime finishedAt,
      int sent,
      int failed,
      bool simulated,
      String? stoppedBy,
      List<(String, String)> errors});
}

/// @nodoc
class _$SyncRunRecordCopyWithImpl<$Res>
    implements $SyncRunRecordCopyWith<$Res> {
  _$SyncRunRecordCopyWithImpl(this._self, this._then);

  final SyncRunRecord _self;
  final $Res Function(SyncRunRecord) _then;

  /// Create a copy of SyncRunRecord
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? finishedAt = null,
    Object? sent = null,
    Object? failed = null,
    Object? simulated = null,
    Object? stoppedBy = freezed,
    Object? errors = null,
  }) {
    return _then(_self.copyWith(
      finishedAt: null == finishedAt
          ? _self.finishedAt
          : finishedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      sent: null == sent
          ? _self.sent
          : sent // ignore: cast_nullable_to_non_nullable
              as int,
      failed: null == failed
          ? _self.failed
          : failed // ignore: cast_nullable_to_non_nullable
              as int,
      simulated: null == simulated
          ? _self.simulated
          : simulated // ignore: cast_nullable_to_non_nullable
              as bool,
      stoppedBy: freezed == stoppedBy
          ? _self.stoppedBy
          : stoppedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      errors: null == errors
          ? _self.errors
          : errors // ignore: cast_nullable_to_non_nullable
              as List<(String, String)>,
    ));
  }
}

/// Adds pattern-matching-related methods to [SyncRunRecord].
extension SyncRunRecordPatterns on SyncRunRecord {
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
    TResult Function(_SyncRunRecord value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SyncRunRecord() when $default != null:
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
    TResult Function(_SyncRunRecord value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SyncRunRecord():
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
    TResult? Function(_SyncRunRecord value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SyncRunRecord() when $default != null:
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
    TResult Function(DateTime finishedAt, int sent, int failed, bool simulated,
            String? stoppedBy, List<(String, String)> errors)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SyncRunRecord() when $default != null:
        return $default(_that.finishedAt, _that.sent, _that.failed,
            _that.simulated, _that.stoppedBy, _that.errors);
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
    TResult Function(DateTime finishedAt, int sent, int failed, bool simulated,
            String? stoppedBy, List<(String, String)> errors)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SyncRunRecord():
        return $default(_that.finishedAt, _that.sent, _that.failed,
            _that.simulated, _that.stoppedBy, _that.errors);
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
    TResult? Function(DateTime finishedAt, int sent, int failed, bool simulated,
            String? stoppedBy, List<(String, String)> errors)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SyncRunRecord() when $default != null:
        return $default(_that.finishedAt, _that.sent, _that.failed,
            _that.simulated, _that.stoppedBy, _that.errors);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _SyncRunRecord implements SyncRunRecord {
  const _SyncRunRecord(
      {required this.finishedAt,
      required this.sent,
      required this.failed,
      required this.simulated,
      this.stoppedBy,
      final List<(String, String)> errors = const <(String, String)>[]})
      : _errors = errors;

  @override
  final DateTime finishedAt;
  @override
  final int sent;
  @override
  final int failed;

  /// True for demo runs (in-memory server simulation).
  @override
  final bool simulated;

  /// Message key when the run stopped early (offline, session expired…).
  @override
  final String? stoppedBy;

  /// (report label, message) of each failed item.
  final List<(String, String)> _errors;

  /// (report label, message) of each failed item.
  @override
  @JsonKey()
  List<(String, String)> get errors {
    if (_errors is EqualUnmodifiableListView) return _errors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_errors);
  }

  /// Create a copy of SyncRunRecord
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SyncRunRecordCopyWith<_SyncRunRecord> get copyWith =>
      __$SyncRunRecordCopyWithImpl<_SyncRunRecord>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SyncRunRecord &&
            (identical(other.finishedAt, finishedAt) ||
                other.finishedAt == finishedAt) &&
            (identical(other.sent, sent) || other.sent == sent) &&
            (identical(other.failed, failed) || other.failed == failed) &&
            (identical(other.simulated, simulated) ||
                other.simulated == simulated) &&
            (identical(other.stoppedBy, stoppedBy) ||
                other.stoppedBy == stoppedBy) &&
            const DeepCollectionEquality().equals(other._errors, _errors));
  }

  @override
  int get hashCode => Object.hash(runtimeType, finishedAt, sent, failed,
      simulated, stoppedBy, const DeepCollectionEquality().hash(_errors));

  @override
  String toString() {
    return 'SyncRunRecord(finishedAt: $finishedAt, sent: $sent, failed: $failed, simulated: $simulated, stoppedBy: $stoppedBy, errors: $errors)';
  }
}

/// @nodoc
abstract mixin class _$SyncRunRecordCopyWith<$Res>
    implements $SyncRunRecordCopyWith<$Res> {
  factory _$SyncRunRecordCopyWith(
          _SyncRunRecord value, $Res Function(_SyncRunRecord) _then) =
      __$SyncRunRecordCopyWithImpl;
  @override
  @useResult
  $Res call(
      {DateTime finishedAt,
      int sent,
      int failed,
      bool simulated,
      String? stoppedBy,
      List<(String, String)> errors});
}

/// @nodoc
class __$SyncRunRecordCopyWithImpl<$Res>
    implements _$SyncRunRecordCopyWith<$Res> {
  __$SyncRunRecordCopyWithImpl(this._self, this._then);

  final _SyncRunRecord _self;
  final $Res Function(_SyncRunRecord) _then;

  /// Create a copy of SyncRunRecord
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? finishedAt = null,
    Object? sent = null,
    Object? failed = null,
    Object? simulated = null,
    Object? stoppedBy = freezed,
    Object? errors = null,
  }) {
    return _then(_SyncRunRecord(
      finishedAt: null == finishedAt
          ? _self.finishedAt
          : finishedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      sent: null == sent
          ? _self.sent
          : sent // ignore: cast_nullable_to_non_nullable
              as int,
      failed: null == failed
          ? _self.failed
          : failed // ignore: cast_nullable_to_non_nullable
              as int,
      simulated: null == simulated
          ? _self.simulated
          : simulated // ignore: cast_nullable_to_non_nullable
              as bool,
      stoppedBy: freezed == stoppedBy
          ? _self.stoppedBy
          : stoppedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      errors: null == errors
          ? _self._errors
          : errors // ignore: cast_nullable_to_non_nullable
              as List<(String, String)>,
    ));
  }
}

/// @nodoc
mixin _$SyncOverview {
  /// Reports with work for the server (unsent changes, queued
  /// validation) and emergency reports waiting for an affair link.
  List<VisiteDraft> get queue;
  bool get isRunning;
  List<SyncRunRecord> get history;
  int get done;
  int get total;

  /// Create a copy of SyncOverview
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SyncOverviewCopyWith<SyncOverview> get copyWith =>
      _$SyncOverviewCopyWithImpl<SyncOverview>(
          this as SyncOverview, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SyncOverview &&
            const DeepCollectionEquality().equals(other.queue, queue) &&
            (identical(other.isRunning, isRunning) ||
                other.isRunning == isRunning) &&
            const DeepCollectionEquality().equals(other.history, history) &&
            (identical(other.done, done) || other.done == done) &&
            (identical(other.total, total) || other.total == total));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(queue),
      isRunning,
      const DeepCollectionEquality().hash(history),
      done,
      total);

  @override
  String toString() {
    return 'SyncOverview(queue: $queue, isRunning: $isRunning, history: $history, done: $done, total: $total)';
  }
}

/// @nodoc
abstract mixin class $SyncOverviewCopyWith<$Res> {
  factory $SyncOverviewCopyWith(
          SyncOverview value, $Res Function(SyncOverview) _then) =
      _$SyncOverviewCopyWithImpl;
  @useResult
  $Res call(
      {List<VisiteDraft> queue,
      bool isRunning,
      List<SyncRunRecord> history,
      int done,
      int total});
}

/// @nodoc
class _$SyncOverviewCopyWithImpl<$Res> implements $SyncOverviewCopyWith<$Res> {
  _$SyncOverviewCopyWithImpl(this._self, this._then);

  final SyncOverview _self;
  final $Res Function(SyncOverview) _then;

  /// Create a copy of SyncOverview
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? queue = null,
    Object? isRunning = null,
    Object? history = null,
    Object? done = null,
    Object? total = null,
  }) {
    return _then(_self.copyWith(
      queue: null == queue
          ? _self.queue
          : queue // ignore: cast_nullable_to_non_nullable
              as List<VisiteDraft>,
      isRunning: null == isRunning
          ? _self.isRunning
          : isRunning // ignore: cast_nullable_to_non_nullable
              as bool,
      history: null == history
          ? _self.history
          : history // ignore: cast_nullable_to_non_nullable
              as List<SyncRunRecord>,
      done: null == done
          ? _self.done
          : done // ignore: cast_nullable_to_non_nullable
              as int,
      total: null == total
          ? _self.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// Adds pattern-matching-related methods to [SyncOverview].
extension SyncOverviewPatterns on SyncOverview {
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
    TResult Function(_SyncOverview value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SyncOverview() when $default != null:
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
    TResult Function(_SyncOverview value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SyncOverview():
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
    TResult? Function(_SyncOverview value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SyncOverview() when $default != null:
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
    TResult Function(List<VisiteDraft> queue, bool isRunning,
            List<SyncRunRecord> history, int done, int total)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SyncOverview() when $default != null:
        return $default(_that.queue, _that.isRunning, _that.history, _that.done,
            _that.total);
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
    TResult Function(List<VisiteDraft> queue, bool isRunning,
            List<SyncRunRecord> history, int done, int total)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SyncOverview():
        return $default(_that.queue, _that.isRunning, _that.history, _that.done,
            _that.total);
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
    TResult? Function(List<VisiteDraft> queue, bool isRunning,
            List<SyncRunRecord> history, int done, int total)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SyncOverview() when $default != null:
        return $default(_that.queue, _that.isRunning, _that.history, _that.done,
            _that.total);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _SyncOverview extends SyncOverview {
  const _SyncOverview(
      {required final List<VisiteDraft> queue,
      required this.isRunning,
      required final List<SyncRunRecord> history,
      this.done = 0,
      this.total = 0})
      : _queue = queue,
        _history = history,
        super._();

  /// Reports with work for the server (unsent changes, queued
  /// validation) and emergency reports waiting for an affair link.
  final List<VisiteDraft> _queue;

  /// Reports with work for the server (unsent changes, queued
  /// validation) and emergency reports waiting for an affair link.
  @override
  List<VisiteDraft> get queue {
    if (_queue is EqualUnmodifiableListView) return _queue;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_queue);
  }

  @override
  final bool isRunning;
  final List<SyncRunRecord> _history;
  @override
  List<SyncRunRecord> get history {
    if (_history is EqualUnmodifiableListView) return _history;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_history);
  }

  @override
  @JsonKey()
  final int done;
  @override
  @JsonKey()
  final int total;

  /// Create a copy of SyncOverview
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SyncOverviewCopyWith<_SyncOverview> get copyWith =>
      __$SyncOverviewCopyWithImpl<_SyncOverview>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SyncOverview &&
            const DeepCollectionEquality().equals(other._queue, _queue) &&
            (identical(other.isRunning, isRunning) ||
                other.isRunning == isRunning) &&
            const DeepCollectionEquality().equals(other._history, _history) &&
            (identical(other.done, done) || other.done == done) &&
            (identical(other.total, total) || other.total == total));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_queue),
      isRunning,
      const DeepCollectionEquality().hash(_history),
      done,
      total);

  @override
  String toString() {
    return 'SyncOverview(queue: $queue, isRunning: $isRunning, history: $history, done: $done, total: $total)';
  }
}

/// @nodoc
abstract mixin class _$SyncOverviewCopyWith<$Res>
    implements $SyncOverviewCopyWith<$Res> {
  factory _$SyncOverviewCopyWith(
          _SyncOverview value, $Res Function(_SyncOverview) _then) =
      __$SyncOverviewCopyWithImpl;
  @override
  @useResult
  $Res call(
      {List<VisiteDraft> queue,
      bool isRunning,
      List<SyncRunRecord> history,
      int done,
      int total});
}

/// @nodoc
class __$SyncOverviewCopyWithImpl<$Res>
    implements _$SyncOverviewCopyWith<$Res> {
  __$SyncOverviewCopyWithImpl(this._self, this._then);

  final _SyncOverview _self;
  final $Res Function(_SyncOverview) _then;

  /// Create a copy of SyncOverview
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? queue = null,
    Object? isRunning = null,
    Object? history = null,
    Object? done = null,
    Object? total = null,
  }) {
    return _then(_SyncOverview(
      queue: null == queue
          ? _self._queue
          : queue // ignore: cast_nullable_to_non_nullable
              as List<VisiteDraft>,
      isRunning: null == isRunning
          ? _self.isRunning
          : isRunning // ignore: cast_nullable_to_non_nullable
              as bool,
      history: null == history
          ? _self._history
          : history // ignore: cast_nullable_to_non_nullable
              as List<SyncRunRecord>,
      done: null == done
          ? _self.done
          : done // ignore: cast_nullable_to_non_nullable
              as int,
      total: null == total
          ? _self.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

// dart format on
