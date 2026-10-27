// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fiche_editor_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FicheEditorState {
  Fiche get fiche;
  FormSchema get schema;
  FormValues get values;
  int get sectionIndex;

  /// Errors appear only after the first validation attempt.
  bool get showErrors;
  SaveStatus get saveStatus;
  DateTime? get lastSavedAt;

  /// Create a copy of FicheEditorState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $FicheEditorStateCopyWith<FicheEditorState> get copyWith =>
      _$FicheEditorStateCopyWithImpl<FicheEditorState>(
          this as FicheEditorState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FicheEditorState &&
            (identical(other.fiche, fiche) || other.fiche == fiche) &&
            (identical(other.schema, schema) || other.schema == schema) &&
            const DeepCollectionEquality().equals(other.values, values) &&
            (identical(other.sectionIndex, sectionIndex) ||
                other.sectionIndex == sectionIndex) &&
            (identical(other.showErrors, showErrors) ||
                other.showErrors == showErrors) &&
            (identical(other.saveStatus, saveStatus) ||
                other.saveStatus == saveStatus) &&
            (identical(other.lastSavedAt, lastSavedAt) ||
                other.lastSavedAt == lastSavedAt));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      fiche,
      schema,
      const DeepCollectionEquality().hash(values),
      sectionIndex,
      showErrors,
      saveStatus,
      lastSavedAt);

  @override
  String toString() {
    return 'FicheEditorState(fiche: $fiche, schema: $schema, values: $values, sectionIndex: $sectionIndex, showErrors: $showErrors, saveStatus: $saveStatus, lastSavedAt: $lastSavedAt)';
  }
}

/// @nodoc
abstract mixin class $FicheEditorStateCopyWith<$Res> {
  factory $FicheEditorStateCopyWith(
          FicheEditorState value, $Res Function(FicheEditorState) _then) =
      _$FicheEditorStateCopyWithImpl;
  @useResult
  $Res call(
      {Fiche fiche,
      FormSchema schema,
      FormValues values,
      int sectionIndex,
      bool showErrors,
      SaveStatus saveStatus,
      DateTime? lastSavedAt});

  $FicheCopyWith<$Res> get fiche;
}

/// @nodoc
class _$FicheEditorStateCopyWithImpl<$Res>
    implements $FicheEditorStateCopyWith<$Res> {
  _$FicheEditorStateCopyWithImpl(this._self, this._then);

  final FicheEditorState _self;
  final $Res Function(FicheEditorState) _then;

  /// Create a copy of FicheEditorState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fiche = null,
    Object? schema = null,
    Object? values = null,
    Object? sectionIndex = null,
    Object? showErrors = null,
    Object? saveStatus = null,
    Object? lastSavedAt = freezed,
  }) {
    return _then(_self.copyWith(
      fiche: null == fiche
          ? _self.fiche
          : fiche // ignore: cast_nullable_to_non_nullable
              as Fiche,
      schema: null == schema
          ? _self.schema
          : schema // ignore: cast_nullable_to_non_nullable
              as FormSchema,
      values: null == values
          ? _self.values
          : values // ignore: cast_nullable_to_non_nullable
              as FormValues,
      sectionIndex: null == sectionIndex
          ? _self.sectionIndex
          : sectionIndex // ignore: cast_nullable_to_non_nullable
              as int,
      showErrors: null == showErrors
          ? _self.showErrors
          : showErrors // ignore: cast_nullable_to_non_nullable
              as bool,
      saveStatus: null == saveStatus
          ? _self.saveStatus
          : saveStatus // ignore: cast_nullable_to_non_nullable
              as SaveStatus,
      lastSavedAt: freezed == lastSavedAt
          ? _self.lastSavedAt
          : lastSavedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }

  /// Create a copy of FicheEditorState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FicheCopyWith<$Res> get fiche {
    return $FicheCopyWith<$Res>(_self.fiche, (value) {
      return _then(_self.copyWith(fiche: value));
    });
  }
}

/// Adds pattern-matching-related methods to [FicheEditorState].
extension FicheEditorStatePatterns on FicheEditorState {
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
    TResult Function(_FicheEditorState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _FicheEditorState() when $default != null:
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
    TResult Function(_FicheEditorState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FicheEditorState():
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
    TResult? Function(_FicheEditorState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FicheEditorState() when $default != null:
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
            Fiche fiche,
            FormSchema schema,
            FormValues values,
            int sectionIndex,
            bool showErrors,
            SaveStatus saveStatus,
            DateTime? lastSavedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _FicheEditorState() when $default != null:
        return $default(
            _that.fiche,
            _that.schema,
            _that.values,
            _that.sectionIndex,
            _that.showErrors,
            _that.saveStatus,
            _that.lastSavedAt);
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
            Fiche fiche,
            FormSchema schema,
            FormValues values,
            int sectionIndex,
            bool showErrors,
            SaveStatus saveStatus,
            DateTime? lastSavedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FicheEditorState():
        return $default(
            _that.fiche,
            _that.schema,
            _that.values,
            _that.sectionIndex,
            _that.showErrors,
            _that.saveStatus,
            _that.lastSavedAt);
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
            Fiche fiche,
            FormSchema schema,
            FormValues values,
            int sectionIndex,
            bool showErrors,
            SaveStatus saveStatus,
            DateTime? lastSavedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FicheEditorState() when $default != null:
        return $default(
            _that.fiche,
            _that.schema,
            _that.values,
            _that.sectionIndex,
            _that.showErrors,
            _that.saveStatus,
            _that.lastSavedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _FicheEditorState extends FicheEditorState {
  const _FicheEditorState(
      {required this.fiche,
      required this.schema,
      required final FormValues values,
      this.sectionIndex = 0,
      this.showErrors = false,
      this.saveStatus = SaveStatus.saved,
      this.lastSavedAt})
      : _values = values,
        super._();

  @override
  final Fiche fiche;
  @override
  final FormSchema schema;
  final FormValues _values;
  @override
  FormValues get values {
    if (_values is EqualUnmodifiableMapView) return _values;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_values);
  }

  @override
  @JsonKey()
  final int sectionIndex;

  /// Errors appear only after the first validation attempt.
  @override
  @JsonKey()
  final bool showErrors;
  @override
  @JsonKey()
  final SaveStatus saveStatus;
  @override
  final DateTime? lastSavedAt;

  /// Create a copy of FicheEditorState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$FicheEditorStateCopyWith<_FicheEditorState> get copyWith =>
      __$FicheEditorStateCopyWithImpl<_FicheEditorState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _FicheEditorState &&
            (identical(other.fiche, fiche) || other.fiche == fiche) &&
            (identical(other.schema, schema) || other.schema == schema) &&
            const DeepCollectionEquality().equals(other._values, _values) &&
            (identical(other.sectionIndex, sectionIndex) ||
                other.sectionIndex == sectionIndex) &&
            (identical(other.showErrors, showErrors) ||
                other.showErrors == showErrors) &&
            (identical(other.saveStatus, saveStatus) ||
                other.saveStatus == saveStatus) &&
            (identical(other.lastSavedAt, lastSavedAt) ||
                other.lastSavedAt == lastSavedAt));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      fiche,
      schema,
      const DeepCollectionEquality().hash(_values),
      sectionIndex,
      showErrors,
      saveStatus,
      lastSavedAt);

  @override
  String toString() {
    return 'FicheEditorState(fiche: $fiche, schema: $schema, values: $values, sectionIndex: $sectionIndex, showErrors: $showErrors, saveStatus: $saveStatus, lastSavedAt: $lastSavedAt)';
  }
}

/// @nodoc
abstract mixin class _$FicheEditorStateCopyWith<$Res>
    implements $FicheEditorStateCopyWith<$Res> {
  factory _$FicheEditorStateCopyWith(
          _FicheEditorState value, $Res Function(_FicheEditorState) _then) =
      __$FicheEditorStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {Fiche fiche,
      FormSchema schema,
      FormValues values,
      int sectionIndex,
      bool showErrors,
      SaveStatus saveStatus,
      DateTime? lastSavedAt});

  @override
  $FicheCopyWith<$Res> get fiche;
}

/// @nodoc
class __$FicheEditorStateCopyWithImpl<$Res>
    implements _$FicheEditorStateCopyWith<$Res> {
  __$FicheEditorStateCopyWithImpl(this._self, this._then);

  final _FicheEditorState _self;
  final $Res Function(_FicheEditorState) _then;

  /// Create a copy of FicheEditorState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? fiche = null,
    Object? schema = null,
    Object? values = null,
    Object? sectionIndex = null,
    Object? showErrors = null,
    Object? saveStatus = null,
    Object? lastSavedAt = freezed,
  }) {
    return _then(_FicheEditorState(
      fiche: null == fiche
          ? _self.fiche
          : fiche // ignore: cast_nullable_to_non_nullable
              as Fiche,
      schema: null == schema
          ? _self.schema
          : schema // ignore: cast_nullable_to_non_nullable
              as FormSchema,
      values: null == values
          ? _self._values
          : values // ignore: cast_nullable_to_non_nullable
              as FormValues,
      sectionIndex: null == sectionIndex
          ? _self.sectionIndex
          : sectionIndex // ignore: cast_nullable_to_non_nullable
              as int,
      showErrors: null == showErrors
          ? _self.showErrors
          : showErrors // ignore: cast_nullable_to_non_nullable
              as bool,
      saveStatus: null == saveStatus
          ? _self.saveStatus
          : saveStatus // ignore: cast_nullable_to_non_nullable
              as SaveStatus,
      lastSavedAt: freezed == lastSavedAt
          ? _self.lastSavedAt
          : lastSavedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }

  /// Create a copy of FicheEditorState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FicheCopyWith<$Res> get fiche {
    return $FicheCopyWith<$Res>(_self.fiche, (value) {
      return _then(_self.copyWith(fiche: value));
    });
  }
}

// dart format on
