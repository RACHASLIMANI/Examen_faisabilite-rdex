// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'engineer.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Engineer {
  String get matricule;
  String get fullName;
  String get structure;
  String get role;

  /// Agency / CDE code (`UserResource.structure.code`).
  String? get structureCode;

  /// Directorate. Optional: not part of any known user payload yet, so it
  /// is only displayed when a data source actually provides it.
  String? get direction;

  /// Signed in with the local verifier ("Se connecter hors ligne"): no
  /// authenticated request is made during this session.
  bool get offline;

  /// Create a copy of Engineer
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $EngineerCopyWith<Engineer> get copyWith =>
      _$EngineerCopyWithImpl<Engineer>(this as Engineer, _$identity);

  /// Serializes this Engineer to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Engineer &&
            (identical(other.matricule, matricule) ||
                other.matricule == matricule) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.structure, structure) ||
                other.structure == structure) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.structureCode, structureCode) ||
                other.structureCode == structureCode) &&
            (identical(other.direction, direction) ||
                other.direction == direction) &&
            (identical(other.offline, offline) || other.offline == offline));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, matricule, fullName, structure,
      role, structureCode, direction, offline);

  @override
  String toString() {
    return 'Engineer(matricule: $matricule, fullName: $fullName, structure: $structure, role: $role, structureCode: $structureCode, direction: $direction, offline: $offline)';
  }
}

/// @nodoc
abstract mixin class $EngineerCopyWith<$Res> {
  factory $EngineerCopyWith(Engineer value, $Res Function(Engineer) _then) =
      _$EngineerCopyWithImpl;
  @useResult
  $Res call(
      {String matricule,
      String fullName,
      String structure,
      String role,
      String? structureCode,
      String? direction,
      bool offline});
}

/// @nodoc
class _$EngineerCopyWithImpl<$Res> implements $EngineerCopyWith<$Res> {
  _$EngineerCopyWithImpl(this._self, this._then);

  final Engineer _self;
  final $Res Function(Engineer) _then;

  /// Create a copy of Engineer
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? matricule = null,
    Object? fullName = null,
    Object? structure = null,
    Object? role = null,
    Object? structureCode = freezed,
    Object? direction = freezed,
    Object? offline = null,
  }) {
    return _then(_self.copyWith(
      matricule: null == matricule
          ? _self.matricule
          : matricule // ignore: cast_nullable_to_non_nullable
              as String,
      fullName: null == fullName
          ? _self.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String,
      structure: null == structure
          ? _self.structure
          : structure // ignore: cast_nullable_to_non_nullable
              as String,
      role: null == role
          ? _self.role
          : role // ignore: cast_nullable_to_non_nullable
              as String,
      structureCode: freezed == structureCode
          ? _self.structureCode
          : structureCode // ignore: cast_nullable_to_non_nullable
              as String?,
      direction: freezed == direction
          ? _self.direction
          : direction // ignore: cast_nullable_to_non_nullable
              as String?,
      offline: null == offline
          ? _self.offline
          : offline // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [Engineer].
extension EngineerPatterns on Engineer {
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
    TResult Function(_Engineer value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Engineer() when $default != null:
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
    TResult Function(_Engineer value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Engineer():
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
    TResult? Function(_Engineer value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Engineer() when $default != null:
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
            String matricule,
            String fullName,
            String structure,
            String role,
            String? structureCode,
            String? direction,
            bool offline)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Engineer() when $default != null:
        return $default(_that.matricule, _that.fullName, _that.structure,
            _that.role, _that.structureCode, _that.direction, _that.offline);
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
    TResult Function(String matricule, String fullName, String structure,
            String role, String? structureCode, String? direction, bool offline)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Engineer():
        return $default(_that.matricule, _that.fullName, _that.structure,
            _that.role, _that.structureCode, _that.direction, _that.offline);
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
            String matricule,
            String fullName,
            String structure,
            String role,
            String? structureCode,
            String? direction,
            bool offline)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Engineer() when $default != null:
        return $default(_that.matricule, _that.fullName, _that.structure,
            _that.role, _that.structureCode, _that.direction, _that.offline);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Engineer implements Engineer {
  const _Engineer(
      {required this.matricule,
      required this.fullName,
      required this.structure,
      required this.role,
      this.structureCode,
      this.direction,
      this.offline = false});
  factory _Engineer.fromJson(Map<String, dynamic> json) =>
      _$EngineerFromJson(json);

  @override
  final String matricule;
  @override
  final String fullName;
  @override
  final String structure;
  @override
  final String role;

  /// Agency / CDE code (`UserResource.structure.code`).
  @override
  final String? structureCode;

  /// Directorate. Optional: not part of any known user payload yet, so it
  /// is only displayed when a data source actually provides it.
  @override
  final String? direction;

  /// Signed in with the local verifier ("Se connecter hors ligne"): no
  /// authenticated request is made during this session.
  @override
  @JsonKey()
  final bool offline;

  /// Create a copy of Engineer
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$EngineerCopyWith<_Engineer> get copyWith =>
      __$EngineerCopyWithImpl<_Engineer>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$EngineerToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Engineer &&
            (identical(other.matricule, matricule) ||
                other.matricule == matricule) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.structure, structure) ||
                other.structure == structure) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.structureCode, structureCode) ||
                other.structureCode == structureCode) &&
            (identical(other.direction, direction) ||
                other.direction == direction) &&
            (identical(other.offline, offline) || other.offline == offline));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, matricule, fullName, structure,
      role, structureCode, direction, offline);

  @override
  String toString() {
    return 'Engineer(matricule: $matricule, fullName: $fullName, structure: $structure, role: $role, structureCode: $structureCode, direction: $direction, offline: $offline)';
  }
}

/// @nodoc
abstract mixin class _$EngineerCopyWith<$Res>
    implements $EngineerCopyWith<$Res> {
  factory _$EngineerCopyWith(_Engineer value, $Res Function(_Engineer) _then) =
      __$EngineerCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String matricule,
      String fullName,
      String structure,
      String role,
      String? structureCode,
      String? direction,
      bool offline});
}

/// @nodoc
class __$EngineerCopyWithImpl<$Res> implements _$EngineerCopyWith<$Res> {
  __$EngineerCopyWithImpl(this._self, this._then);

  final _Engineer _self;
  final $Res Function(_Engineer) _then;

  /// Create a copy of Engineer
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? matricule = null,
    Object? fullName = null,
    Object? structure = null,
    Object? role = null,
    Object? structureCode = freezed,
    Object? direction = freezed,
    Object? offline = null,
  }) {
    return _then(_Engineer(
      matricule: null == matricule
          ? _self.matricule
          : matricule // ignore: cast_nullable_to_non_nullable
              as String,
      fullName: null == fullName
          ? _self.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String,
      structure: null == structure
          ? _self.structure
          : structure // ignore: cast_nullable_to_non_nullable
              as String,
      role: null == role
          ? _self.role
          : role // ignore: cast_nullable_to_non_nullable
              as String,
      structureCode: freezed == structureCode
          ? _self.structureCode
          : structureCode // ignore: cast_nullable_to_non_nullable
              as String?,
      direction: freezed == direction
          ? _self.direction
          : direction // ignore: cast_nullable_to_non_nullable
              as String?,
      offline: null == offline
          ? _self.offline
          : offline // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

// dart format on
