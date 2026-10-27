// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fiche.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FicheContext {
  String get affaireCode;
  String get affaireTitle;
  String get siteCode;
  String get siteAddress;

  /// Create a copy of FicheContext
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $FicheContextCopyWith<FicheContext> get copyWith =>
      _$FicheContextCopyWithImpl<FicheContext>(
          this as FicheContext, _$identity);

  /// Serializes this FicheContext to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FicheContext &&
            (identical(other.affaireCode, affaireCode) ||
                other.affaireCode == affaireCode) &&
            (identical(other.affaireTitle, affaireTitle) ||
                other.affaireTitle == affaireTitle) &&
            (identical(other.siteCode, siteCode) ||
                other.siteCode == siteCode) &&
            (identical(other.siteAddress, siteAddress) ||
                other.siteAddress == siteAddress));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, affaireCode, affaireTitle, siteCode, siteAddress);

  @override
  String toString() {
    return 'FicheContext(affaireCode: $affaireCode, affaireTitle: $affaireTitle, siteCode: $siteCode, siteAddress: $siteAddress)';
  }
}

/// @nodoc
abstract mixin class $FicheContextCopyWith<$Res> {
  factory $FicheContextCopyWith(
          FicheContext value, $Res Function(FicheContext) _then) =
      _$FicheContextCopyWithImpl;
  @useResult
  $Res call(
      {String affaireCode,
      String affaireTitle,
      String siteCode,
      String siteAddress});
}

/// @nodoc
class _$FicheContextCopyWithImpl<$Res> implements $FicheContextCopyWith<$Res> {
  _$FicheContextCopyWithImpl(this._self, this._then);

  final FicheContext _self;
  final $Res Function(FicheContext) _then;

  /// Create a copy of FicheContext
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? affaireCode = null,
    Object? affaireTitle = null,
    Object? siteCode = null,
    Object? siteAddress = null,
  }) {
    return _then(_self.copyWith(
      affaireCode: null == affaireCode
          ? _self.affaireCode
          : affaireCode // ignore: cast_nullable_to_non_nullable
              as String,
      affaireTitle: null == affaireTitle
          ? _self.affaireTitle
          : affaireTitle // ignore: cast_nullable_to_non_nullable
              as String,
      siteCode: null == siteCode
          ? _self.siteCode
          : siteCode // ignore: cast_nullable_to_non_nullable
              as String,
      siteAddress: null == siteAddress
          ? _self.siteAddress
          : siteAddress // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [FicheContext].
extension FicheContextPatterns on FicheContext {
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
    TResult Function(_FicheContext value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _FicheContext() when $default != null:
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
    TResult Function(_FicheContext value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FicheContext():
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
    TResult? Function(_FicheContext value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FicheContext() when $default != null:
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
    TResult Function(String affaireCode, String affaireTitle, String siteCode,
            String siteAddress)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _FicheContext() when $default != null:
        return $default(_that.affaireCode, _that.affaireTitle, _that.siteCode,
            _that.siteAddress);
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
    TResult Function(String affaireCode, String affaireTitle, String siteCode,
            String siteAddress)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FicheContext():
        return $default(_that.affaireCode, _that.affaireTitle, _that.siteCode,
            _that.siteAddress);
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
    TResult? Function(String affaireCode, String affaireTitle, String siteCode,
            String siteAddress)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FicheContext() when $default != null:
        return $default(_that.affaireCode, _that.affaireTitle, _that.siteCode,
            _that.siteAddress);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _FicheContext implements FicheContext {
  const _FicheContext(
      {required this.affaireCode,
      required this.affaireTitle,
      required this.siteCode,
      required this.siteAddress});
  factory _FicheContext.fromJson(Map<String, dynamic> json) =>
      _$FicheContextFromJson(json);

  @override
  final String affaireCode;
  @override
  final String affaireTitle;
  @override
  final String siteCode;
  @override
  final String siteAddress;

  /// Create a copy of FicheContext
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$FicheContextCopyWith<_FicheContext> get copyWith =>
      __$FicheContextCopyWithImpl<_FicheContext>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$FicheContextToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _FicheContext &&
            (identical(other.affaireCode, affaireCode) ||
                other.affaireCode == affaireCode) &&
            (identical(other.affaireTitle, affaireTitle) ||
                other.affaireTitle == affaireTitle) &&
            (identical(other.siteCode, siteCode) ||
                other.siteCode == siteCode) &&
            (identical(other.siteAddress, siteAddress) ||
                other.siteAddress == siteAddress));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, affaireCode, affaireTitle, siteCode, siteAddress);

  @override
  String toString() {
    return 'FicheContext(affaireCode: $affaireCode, affaireTitle: $affaireTitle, siteCode: $siteCode, siteAddress: $siteAddress)';
  }
}

/// @nodoc
abstract mixin class _$FicheContextCopyWith<$Res>
    implements $FicheContextCopyWith<$Res> {
  factory _$FicheContextCopyWith(
          _FicheContext value, $Res Function(_FicheContext) _then) =
      __$FicheContextCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String affaireCode,
      String affaireTitle,
      String siteCode,
      String siteAddress});
}

/// @nodoc
class __$FicheContextCopyWithImpl<$Res>
    implements _$FicheContextCopyWith<$Res> {
  __$FicheContextCopyWithImpl(this._self, this._then);

  final _FicheContext _self;
  final $Res Function(_FicheContext) _then;

  /// Create a copy of FicheContext
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? affaireCode = null,
    Object? affaireTitle = null,
    Object? siteCode = null,
    Object? siteAddress = null,
  }) {
    return _then(_FicheContext(
      affaireCode: null == affaireCode
          ? _self.affaireCode
          : affaireCode // ignore: cast_nullable_to_non_nullable
              as String,
      affaireTitle: null == affaireTitle
          ? _self.affaireTitle
          : affaireTitle // ignore: cast_nullable_to_non_nullable
              as String,
      siteCode: null == siteCode
          ? _self.siteCode
          : siteCode // ignore: cast_nullable_to_non_nullable
              as String,
      siteAddress: null == siteAddress
          ? _self.siteAddress
          : siteAddress // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
mixin _$EmergencyInfo {
  String get locationDescription;
  String get reason;
  double? get latitude;
  double? get longitude;

  /// Create a copy of EmergencyInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $EmergencyInfoCopyWith<EmergencyInfo> get copyWith =>
      _$EmergencyInfoCopyWithImpl<EmergencyInfo>(
          this as EmergencyInfo, _$identity);

  /// Serializes this EmergencyInfo to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is EmergencyInfo &&
            (identical(other.locationDescription, locationDescription) ||
                other.locationDescription == locationDescription) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, locationDescription, reason, latitude, longitude);

  @override
  String toString() {
    return 'EmergencyInfo(locationDescription: $locationDescription, reason: $reason, latitude: $latitude, longitude: $longitude)';
  }
}

/// @nodoc
abstract mixin class $EmergencyInfoCopyWith<$Res> {
  factory $EmergencyInfoCopyWith(
          EmergencyInfo value, $Res Function(EmergencyInfo) _then) =
      _$EmergencyInfoCopyWithImpl;
  @useResult
  $Res call(
      {String locationDescription,
      String reason,
      double? latitude,
      double? longitude});
}

/// @nodoc
class _$EmergencyInfoCopyWithImpl<$Res>
    implements $EmergencyInfoCopyWith<$Res> {
  _$EmergencyInfoCopyWithImpl(this._self, this._then);

  final EmergencyInfo _self;
  final $Res Function(EmergencyInfo) _then;

  /// Create a copy of EmergencyInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? locationDescription = null,
    Object? reason = null,
    Object? latitude = freezed,
    Object? longitude = freezed,
  }) {
    return _then(_self.copyWith(
      locationDescription: null == locationDescription
          ? _self.locationDescription
          : locationDescription // ignore: cast_nullable_to_non_nullable
              as String,
      reason: null == reason
          ? _self.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String,
      latitude: freezed == latitude
          ? _self.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double?,
      longitude: freezed == longitude
          ? _self.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

/// Adds pattern-matching-related methods to [EmergencyInfo].
extension EmergencyInfoPatterns on EmergencyInfo {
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
    TResult Function(_EmergencyInfo value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EmergencyInfo() when $default != null:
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
    TResult Function(_EmergencyInfo value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EmergencyInfo():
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
    TResult? Function(_EmergencyInfo value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EmergencyInfo() when $default != null:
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
    TResult Function(String locationDescription, String reason,
            double? latitude, double? longitude)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EmergencyInfo() when $default != null:
        return $default(_that.locationDescription, _that.reason, _that.latitude,
            _that.longitude);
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
    TResult Function(String locationDescription, String reason,
            double? latitude, double? longitude)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EmergencyInfo():
        return $default(_that.locationDescription, _that.reason, _that.latitude,
            _that.longitude);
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
    TResult? Function(String locationDescription, String reason,
            double? latitude, double? longitude)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EmergencyInfo() when $default != null:
        return $default(_that.locationDescription, _that.reason, _that.latitude,
            _that.longitude);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _EmergencyInfo implements EmergencyInfo {
  const _EmergencyInfo(
      {required this.locationDescription,
      required this.reason,
      this.latitude,
      this.longitude});
  factory _EmergencyInfo.fromJson(Map<String, dynamic> json) =>
      _$EmergencyInfoFromJson(json);

  @override
  final String locationDescription;
  @override
  final String reason;
  @override
  final double? latitude;
  @override
  final double? longitude;

  /// Create a copy of EmergencyInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$EmergencyInfoCopyWith<_EmergencyInfo> get copyWith =>
      __$EmergencyInfoCopyWithImpl<_EmergencyInfo>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$EmergencyInfoToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _EmergencyInfo &&
            (identical(other.locationDescription, locationDescription) ||
                other.locationDescription == locationDescription) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, locationDescription, reason, latitude, longitude);

  @override
  String toString() {
    return 'EmergencyInfo(locationDescription: $locationDescription, reason: $reason, latitude: $latitude, longitude: $longitude)';
  }
}

/// @nodoc
abstract mixin class _$EmergencyInfoCopyWith<$Res>
    implements $EmergencyInfoCopyWith<$Res> {
  factory _$EmergencyInfoCopyWith(
          _EmergencyInfo value, $Res Function(_EmergencyInfo) _then) =
      __$EmergencyInfoCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String locationDescription,
      String reason,
      double? latitude,
      double? longitude});
}

/// @nodoc
class __$EmergencyInfoCopyWithImpl<$Res>
    implements _$EmergencyInfoCopyWith<$Res> {
  __$EmergencyInfoCopyWithImpl(this._self, this._then);

  final _EmergencyInfo _self;
  final $Res Function(_EmergencyInfo) _then;

  /// Create a copy of EmergencyInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? locationDescription = null,
    Object? reason = null,
    Object? latitude = freezed,
    Object? longitude = freezed,
  }) {
    return _then(_EmergencyInfo(
      locationDescription: null == locationDescription
          ? _self.locationDescription
          : locationDescription // ignore: cast_nullable_to_non_nullable
              as String,
      reason: null == reason
          ? _self.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String,
      latitude: freezed == latitude
          ? _self.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double?,
      longitude: freezed == longitude
          ? _self.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

/// @nodoc
mixin _$FichePhoto {
  String get id;
  DateTime get createdAt;
  String get caption;

  /// Create a copy of FichePhoto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $FichePhotoCopyWith<FichePhoto> get copyWith =>
      _$FichePhotoCopyWithImpl<FichePhoto>(this as FichePhoto, _$identity);

  /// Serializes this FichePhoto to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FichePhoto &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.caption, caption) || other.caption == caption));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, createdAt, caption);

  @override
  String toString() {
    return 'FichePhoto(id: $id, createdAt: $createdAt, caption: $caption)';
  }
}

/// @nodoc
abstract mixin class $FichePhotoCopyWith<$Res> {
  factory $FichePhotoCopyWith(
          FichePhoto value, $Res Function(FichePhoto) _then) =
      _$FichePhotoCopyWithImpl;
  @useResult
  $Res call({String id, DateTime createdAt, String caption});
}

/// @nodoc
class _$FichePhotoCopyWithImpl<$Res> implements $FichePhotoCopyWith<$Res> {
  _$FichePhotoCopyWithImpl(this._self, this._then);

  final FichePhoto _self;
  final $Res Function(FichePhoto) _then;

  /// Create a copy of FichePhoto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = null,
    Object? caption = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      caption: null == caption
          ? _self.caption
          : caption // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [FichePhoto].
extension FichePhotoPatterns on FichePhoto {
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
    TResult Function(_FichePhoto value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _FichePhoto() when $default != null:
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
    TResult Function(_FichePhoto value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FichePhoto():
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
    TResult? Function(_FichePhoto value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FichePhoto() when $default != null:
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
    TResult Function(String id, DateTime createdAt, String caption)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _FichePhoto() when $default != null:
        return $default(_that.id, _that.createdAt, _that.caption);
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
    TResult Function(String id, DateTime createdAt, String caption) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FichePhoto():
        return $default(_that.id, _that.createdAt, _that.caption);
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
    TResult? Function(String id, DateTime createdAt, String caption)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FichePhoto() when $default != null:
        return $default(_that.id, _that.createdAt, _that.caption);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _FichePhoto implements FichePhoto {
  const _FichePhoto(
      {required this.id, required this.createdAt, this.caption = ''});
  factory _FichePhoto.fromJson(Map<String, dynamic> json) =>
      _$FichePhotoFromJson(json);

  @override
  final String id;
  @override
  final DateTime createdAt;
  @override
  @JsonKey()
  final String caption;

  /// Create a copy of FichePhoto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$FichePhotoCopyWith<_FichePhoto> get copyWith =>
      __$FichePhotoCopyWithImpl<_FichePhoto>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$FichePhotoToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _FichePhoto &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.caption, caption) || other.caption == caption));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, createdAt, caption);

  @override
  String toString() {
    return 'FichePhoto(id: $id, createdAt: $createdAt, caption: $caption)';
  }
}

/// @nodoc
abstract mixin class _$FichePhotoCopyWith<$Res>
    implements $FichePhotoCopyWith<$Res> {
  factory _$FichePhotoCopyWith(
          _FichePhoto value, $Res Function(_FichePhoto) _then) =
      __$FichePhotoCopyWithImpl;
  @override
  @useResult
  $Res call({String id, DateTime createdAt, String caption});
}

/// @nodoc
class __$FichePhotoCopyWithImpl<$Res> implements _$FichePhotoCopyWith<$Res> {
  __$FichePhotoCopyWithImpl(this._self, this._then);

  final _FichePhoto _self;
  final $Res Function(_FichePhoto) _then;

  /// Create a copy of FichePhoto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? createdAt = null,
    Object? caption = null,
  }) {
    return _then(_FichePhoto(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      caption: null == caption
          ? _self.caption
          : caption // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
mixin _$SignaturePoint {
  double get x;
  double get y;

  /// Create a copy of SignaturePoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SignaturePointCopyWith<SignaturePoint> get copyWith =>
      _$SignaturePointCopyWithImpl<SignaturePoint>(
          this as SignaturePoint, _$identity);

  /// Serializes this SignaturePoint to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SignaturePoint &&
            (identical(other.x, x) || other.x == x) &&
            (identical(other.y, y) || other.y == y));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, x, y);

  @override
  String toString() {
    return 'SignaturePoint(x: $x, y: $y)';
  }
}

/// @nodoc
abstract mixin class $SignaturePointCopyWith<$Res> {
  factory $SignaturePointCopyWith(
          SignaturePoint value, $Res Function(SignaturePoint) _then) =
      _$SignaturePointCopyWithImpl;
  @useResult
  $Res call({double x, double y});
}

/// @nodoc
class _$SignaturePointCopyWithImpl<$Res>
    implements $SignaturePointCopyWith<$Res> {
  _$SignaturePointCopyWithImpl(this._self, this._then);

  final SignaturePoint _self;
  final $Res Function(SignaturePoint) _then;

  /// Create a copy of SignaturePoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? x = null,
    Object? y = null,
  }) {
    return _then(_self.copyWith(
      x: null == x
          ? _self.x
          : x // ignore: cast_nullable_to_non_nullable
              as double,
      y: null == y
          ? _self.y
          : y // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// Adds pattern-matching-related methods to [SignaturePoint].
extension SignaturePointPatterns on SignaturePoint {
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
    TResult Function(_SignaturePoint value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SignaturePoint() when $default != null:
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
    TResult Function(_SignaturePoint value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SignaturePoint():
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
    TResult? Function(_SignaturePoint value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SignaturePoint() when $default != null:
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
    TResult Function(double x, double y)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SignaturePoint() when $default != null:
        return $default(_that.x, _that.y);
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
    TResult Function(double x, double y) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SignaturePoint():
        return $default(_that.x, _that.y);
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
    TResult? Function(double x, double y)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SignaturePoint() when $default != null:
        return $default(_that.x, _that.y);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _SignaturePoint implements SignaturePoint {
  const _SignaturePoint(this.x, this.y);
  factory _SignaturePoint.fromJson(Map<String, dynamic> json) =>
      _$SignaturePointFromJson(json);

  @override
  final double x;
  @override
  final double y;

  /// Create a copy of SignaturePoint
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SignaturePointCopyWith<_SignaturePoint> get copyWith =>
      __$SignaturePointCopyWithImpl<_SignaturePoint>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SignaturePointToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SignaturePoint &&
            (identical(other.x, x) || other.x == x) &&
            (identical(other.y, y) || other.y == y));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, x, y);

  @override
  String toString() {
    return 'SignaturePoint(x: $x, y: $y)';
  }
}

/// @nodoc
abstract mixin class _$SignaturePointCopyWith<$Res>
    implements $SignaturePointCopyWith<$Res> {
  factory _$SignaturePointCopyWith(
          _SignaturePoint value, $Res Function(_SignaturePoint) _then) =
      __$SignaturePointCopyWithImpl;
  @override
  @useResult
  $Res call({double x, double y});
}

/// @nodoc
class __$SignaturePointCopyWithImpl<$Res>
    implements _$SignaturePointCopyWith<$Res> {
  __$SignaturePointCopyWithImpl(this._self, this._then);

  final _SignaturePoint _self;
  final $Res Function(_SignaturePoint) _then;

  /// Create a copy of SignaturePoint
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? x = null,
    Object? y = null,
  }) {
    return _then(_SignaturePoint(
      null == x
          ? _self.x
          : x // ignore: cast_nullable_to_non_nullable
              as double,
      null == y
          ? _self.y
          : y // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
mixin _$SignatureData {
  List<List<SignaturePoint>> get strokes;
  String get signerName;
  DateTime get signedAt;

  /// Create a copy of SignatureData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SignatureDataCopyWith<SignatureData> get copyWith =>
      _$SignatureDataCopyWithImpl<SignatureData>(
          this as SignatureData, _$identity);

  /// Serializes this SignatureData to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SignatureData &&
            const DeepCollectionEquality().equals(other.strokes, strokes) &&
            (identical(other.signerName, signerName) ||
                other.signerName == signerName) &&
            (identical(other.signedAt, signedAt) ||
                other.signedAt == signedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType,
      const DeepCollectionEquality().hash(strokes), signerName, signedAt);

  @override
  String toString() {
    return 'SignatureData(strokes: $strokes, signerName: $signerName, signedAt: $signedAt)';
  }
}

/// @nodoc
abstract mixin class $SignatureDataCopyWith<$Res> {
  factory $SignatureDataCopyWith(
          SignatureData value, $Res Function(SignatureData) _then) =
      _$SignatureDataCopyWithImpl;
  @useResult
  $Res call(
      {List<List<SignaturePoint>> strokes,
      String signerName,
      DateTime signedAt});
}

/// @nodoc
class _$SignatureDataCopyWithImpl<$Res>
    implements $SignatureDataCopyWith<$Res> {
  _$SignatureDataCopyWithImpl(this._self, this._then);

  final SignatureData _self;
  final $Res Function(SignatureData) _then;

  /// Create a copy of SignatureData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? strokes = null,
    Object? signerName = null,
    Object? signedAt = null,
  }) {
    return _then(_self.copyWith(
      strokes: null == strokes
          ? _self.strokes
          : strokes // ignore: cast_nullable_to_non_nullable
              as List<List<SignaturePoint>>,
      signerName: null == signerName
          ? _self.signerName
          : signerName // ignore: cast_nullable_to_non_nullable
              as String,
      signedAt: null == signedAt
          ? _self.signedAt
          : signedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// Adds pattern-matching-related methods to [SignatureData].
extension SignatureDataPatterns on SignatureData {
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
    TResult Function(_SignatureData value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SignatureData() when $default != null:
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
    TResult Function(_SignatureData value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SignatureData():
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
    TResult? Function(_SignatureData value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SignatureData() when $default != null:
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
    TResult Function(List<List<SignaturePoint>> strokes, String signerName,
            DateTime signedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SignatureData() when $default != null:
        return $default(_that.strokes, _that.signerName, _that.signedAt);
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
    TResult Function(List<List<SignaturePoint>> strokes, String signerName,
            DateTime signedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SignatureData():
        return $default(_that.strokes, _that.signerName, _that.signedAt);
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
    TResult? Function(List<List<SignaturePoint>> strokes, String signerName,
            DateTime signedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SignatureData() when $default != null:
        return $default(_that.strokes, _that.signerName, _that.signedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _SignatureData implements SignatureData {
  const _SignatureData(
      {required final List<List<SignaturePoint>> strokes,
      required this.signerName,
      required this.signedAt})
      : _strokes = strokes;
  factory _SignatureData.fromJson(Map<String, dynamic> json) =>
      _$SignatureDataFromJson(json);

  final List<List<SignaturePoint>> _strokes;
  @override
  List<List<SignaturePoint>> get strokes {
    if (_strokes is EqualUnmodifiableListView) return _strokes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_strokes);
  }

  @override
  final String signerName;
  @override
  final DateTime signedAt;

  /// Create a copy of SignatureData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SignatureDataCopyWith<_SignatureData> get copyWith =>
      __$SignatureDataCopyWithImpl<_SignatureData>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SignatureDataToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SignatureData &&
            const DeepCollectionEquality().equals(other._strokes, _strokes) &&
            (identical(other.signerName, signerName) ||
                other.signerName == signerName) &&
            (identical(other.signedAt, signedAt) ||
                other.signedAt == signedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType,
      const DeepCollectionEquality().hash(_strokes), signerName, signedAt);

  @override
  String toString() {
    return 'SignatureData(strokes: $strokes, signerName: $signerName, signedAt: $signedAt)';
  }
}

/// @nodoc
abstract mixin class _$SignatureDataCopyWith<$Res>
    implements $SignatureDataCopyWith<$Res> {
  factory _$SignatureDataCopyWith(
          _SignatureData value, $Res Function(_SignatureData) _then) =
      __$SignatureDataCopyWithImpl;
  @override
  @useResult
  $Res call(
      {List<List<SignaturePoint>> strokes,
      String signerName,
      DateTime signedAt});
}

/// @nodoc
class __$SignatureDataCopyWithImpl<$Res>
    implements _$SignatureDataCopyWith<$Res> {
  __$SignatureDataCopyWithImpl(this._self, this._then);

  final _SignatureData _self;
  final $Res Function(_SignatureData) _then;

  /// Create a copy of SignatureData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? strokes = null,
    Object? signerName = null,
    Object? signedAt = null,
  }) {
    return _then(_SignatureData(
      strokes: null == strokes
          ? _self._strokes
          : strokes // ignore: cast_nullable_to_non_nullable
              as List<List<SignaturePoint>>,
      signerName: null == signerName
          ? _self.signerName
          : signerName // ignore: cast_nullable_to_non_nullable
              as String,
      signedAt: null == signedAt
          ? _self.signedAt
          : signedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
mixin _$Fiche {
  /// Client-generated identifier, stable from creation (also the future
  /// idempotency key).
  String get localId;

  /// Human-readable local reference shown to the engineer.
  String get reference;
  String get schemaId;
  FicheStatus get status;
  FicheSyncState get syncState;
  DateTime get createdAt;
  DateTime get updatedAt;
  String get authorName;
  FicheContext? get context;
  EmergencyInfo? get emergency;
  String? get serverId;

  /// Localization key of the last synchronization error.
  String? get syncError;

  /// Form answers keyed by field key (photos and signature included).
  Map<String, Object?> get values;

  /// Create a copy of Fiche
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $FicheCopyWith<Fiche> get copyWith =>
      _$FicheCopyWithImpl<Fiche>(this as Fiche, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Fiche &&
            (identical(other.localId, localId) || other.localId == localId) &&
            (identical(other.reference, reference) ||
                other.reference == reference) &&
            (identical(other.schemaId, schemaId) ||
                other.schemaId == schemaId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.syncState, syncState) ||
                other.syncState == syncState) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.authorName, authorName) ||
                other.authorName == authorName) &&
            (identical(other.context, context) || other.context == context) &&
            (identical(other.emergency, emergency) ||
                other.emergency == emergency) &&
            (identical(other.serverId, serverId) ||
                other.serverId == serverId) &&
            (identical(other.syncError, syncError) ||
                other.syncError == syncError) &&
            const DeepCollectionEquality().equals(other.values, values));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      localId,
      reference,
      schemaId,
      status,
      syncState,
      createdAt,
      updatedAt,
      authorName,
      context,
      emergency,
      serverId,
      syncError,
      const DeepCollectionEquality().hash(values));

  @override
  String toString() {
    return 'Fiche(localId: $localId, reference: $reference, schemaId: $schemaId, status: $status, syncState: $syncState, createdAt: $createdAt, updatedAt: $updatedAt, authorName: $authorName, context: $context, emergency: $emergency, serverId: $serverId, syncError: $syncError, values: $values)';
  }
}

/// @nodoc
abstract mixin class $FicheCopyWith<$Res> {
  factory $FicheCopyWith(Fiche value, $Res Function(Fiche) _then) =
      _$FicheCopyWithImpl;
  @useResult
  $Res call(
      {String localId,
      String reference,
      String schemaId,
      FicheStatus status,
      FicheSyncState syncState,
      DateTime createdAt,
      DateTime updatedAt,
      String authorName,
      FicheContext? context,
      EmergencyInfo? emergency,
      String? serverId,
      String? syncError,
      Map<String, Object?> values});

  $FicheContextCopyWith<$Res>? get context;
  $EmergencyInfoCopyWith<$Res>? get emergency;
}

/// @nodoc
class _$FicheCopyWithImpl<$Res> implements $FicheCopyWith<$Res> {
  _$FicheCopyWithImpl(this._self, this._then);

  final Fiche _self;
  final $Res Function(Fiche) _then;

  /// Create a copy of Fiche
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? localId = null,
    Object? reference = null,
    Object? schemaId = null,
    Object? status = null,
    Object? syncState = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? authorName = null,
    Object? context = freezed,
    Object? emergency = freezed,
    Object? serverId = freezed,
    Object? syncError = freezed,
    Object? values = null,
  }) {
    return _then(_self.copyWith(
      localId: null == localId
          ? _self.localId
          : localId // ignore: cast_nullable_to_non_nullable
              as String,
      reference: null == reference
          ? _self.reference
          : reference // ignore: cast_nullable_to_non_nullable
              as String,
      schemaId: null == schemaId
          ? _self.schemaId
          : schemaId // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as FicheStatus,
      syncState: null == syncState
          ? _self.syncState
          : syncState // ignore: cast_nullable_to_non_nullable
              as FicheSyncState,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      authorName: null == authorName
          ? _self.authorName
          : authorName // ignore: cast_nullable_to_non_nullable
              as String,
      context: freezed == context
          ? _self.context
          : context // ignore: cast_nullable_to_non_nullable
              as FicheContext?,
      emergency: freezed == emergency
          ? _self.emergency
          : emergency // ignore: cast_nullable_to_non_nullable
              as EmergencyInfo?,
      serverId: freezed == serverId
          ? _self.serverId
          : serverId // ignore: cast_nullable_to_non_nullable
              as String?,
      syncError: freezed == syncError
          ? _self.syncError
          : syncError // ignore: cast_nullable_to_non_nullable
              as String?,
      values: null == values
          ? _self.values
          : values // ignore: cast_nullable_to_non_nullable
              as Map<String, Object?>,
    ));
  }

  /// Create a copy of Fiche
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FicheContextCopyWith<$Res>? get context {
    if (_self.context == null) {
      return null;
    }

    return $FicheContextCopyWith<$Res>(_self.context!, (value) {
      return _then(_self.copyWith(context: value));
    });
  }

  /// Create a copy of Fiche
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $EmergencyInfoCopyWith<$Res>? get emergency {
    if (_self.emergency == null) {
      return null;
    }

    return $EmergencyInfoCopyWith<$Res>(_self.emergency!, (value) {
      return _then(_self.copyWith(emergency: value));
    });
  }
}

/// Adds pattern-matching-related methods to [Fiche].
extension FichePatterns on Fiche {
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
    TResult Function(_Fiche value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Fiche() when $default != null:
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
    TResult Function(_Fiche value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Fiche():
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
    TResult? Function(_Fiche value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Fiche() when $default != null:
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
            String localId,
            String reference,
            String schemaId,
            FicheStatus status,
            FicheSyncState syncState,
            DateTime createdAt,
            DateTime updatedAt,
            String authorName,
            FicheContext? context,
            EmergencyInfo? emergency,
            String? serverId,
            String? syncError,
            Map<String, Object?> values)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Fiche() when $default != null:
        return $default(
            _that.localId,
            _that.reference,
            _that.schemaId,
            _that.status,
            _that.syncState,
            _that.createdAt,
            _that.updatedAt,
            _that.authorName,
            _that.context,
            _that.emergency,
            _that.serverId,
            _that.syncError,
            _that.values);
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
            String localId,
            String reference,
            String schemaId,
            FicheStatus status,
            FicheSyncState syncState,
            DateTime createdAt,
            DateTime updatedAt,
            String authorName,
            FicheContext? context,
            EmergencyInfo? emergency,
            String? serverId,
            String? syncError,
            Map<String, Object?> values)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Fiche():
        return $default(
            _that.localId,
            _that.reference,
            _that.schemaId,
            _that.status,
            _that.syncState,
            _that.createdAt,
            _that.updatedAt,
            _that.authorName,
            _that.context,
            _that.emergency,
            _that.serverId,
            _that.syncError,
            _that.values);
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
            String localId,
            String reference,
            String schemaId,
            FicheStatus status,
            FicheSyncState syncState,
            DateTime createdAt,
            DateTime updatedAt,
            String authorName,
            FicheContext? context,
            EmergencyInfo? emergency,
            String? serverId,
            String? syncError,
            Map<String, Object?> values)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Fiche() when $default != null:
        return $default(
            _that.localId,
            _that.reference,
            _that.schemaId,
            _that.status,
            _that.syncState,
            _that.createdAt,
            _that.updatedAt,
            _that.authorName,
            _that.context,
            _that.emergency,
            _that.serverId,
            _that.syncError,
            _that.values);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _Fiche extends Fiche {
  const _Fiche(
      {required this.localId,
      required this.reference,
      required this.schemaId,
      required this.status,
      required this.syncState,
      required this.createdAt,
      required this.updatedAt,
      required this.authorName,
      this.context,
      this.emergency,
      this.serverId,
      this.syncError,
      final Map<String, Object?> values = const <String, Object?>{}})
      : _values = values,
        super._();

  /// Client-generated identifier, stable from creation (also the future
  /// idempotency key).
  @override
  final String localId;

  /// Human-readable local reference shown to the engineer.
  @override
  final String reference;
  @override
  final String schemaId;
  @override
  final FicheStatus status;
  @override
  final FicheSyncState syncState;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  @override
  final String authorName;
  @override
  final FicheContext? context;
  @override
  final EmergencyInfo? emergency;
  @override
  final String? serverId;

  /// Localization key of the last synchronization error.
  @override
  final String? syncError;

  /// Form answers keyed by field key (photos and signature included).
  final Map<String, Object?> _values;

  /// Form answers keyed by field key (photos and signature included).
  @override
  @JsonKey()
  Map<String, Object?> get values {
    if (_values is EqualUnmodifiableMapView) return _values;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_values);
  }

  /// Create a copy of Fiche
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$FicheCopyWith<_Fiche> get copyWith =>
      __$FicheCopyWithImpl<_Fiche>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Fiche &&
            (identical(other.localId, localId) || other.localId == localId) &&
            (identical(other.reference, reference) ||
                other.reference == reference) &&
            (identical(other.schemaId, schemaId) ||
                other.schemaId == schemaId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.syncState, syncState) ||
                other.syncState == syncState) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.authorName, authorName) ||
                other.authorName == authorName) &&
            (identical(other.context, context) || other.context == context) &&
            (identical(other.emergency, emergency) ||
                other.emergency == emergency) &&
            (identical(other.serverId, serverId) ||
                other.serverId == serverId) &&
            (identical(other.syncError, syncError) ||
                other.syncError == syncError) &&
            const DeepCollectionEquality().equals(other._values, _values));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      localId,
      reference,
      schemaId,
      status,
      syncState,
      createdAt,
      updatedAt,
      authorName,
      context,
      emergency,
      serverId,
      syncError,
      const DeepCollectionEquality().hash(_values));

  @override
  String toString() {
    return 'Fiche(localId: $localId, reference: $reference, schemaId: $schemaId, status: $status, syncState: $syncState, createdAt: $createdAt, updatedAt: $updatedAt, authorName: $authorName, context: $context, emergency: $emergency, serverId: $serverId, syncError: $syncError, values: $values)';
  }
}

/// @nodoc
abstract mixin class _$FicheCopyWith<$Res> implements $FicheCopyWith<$Res> {
  factory _$FicheCopyWith(_Fiche value, $Res Function(_Fiche) _then) =
      __$FicheCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String localId,
      String reference,
      String schemaId,
      FicheStatus status,
      FicheSyncState syncState,
      DateTime createdAt,
      DateTime updatedAt,
      String authorName,
      FicheContext? context,
      EmergencyInfo? emergency,
      String? serverId,
      String? syncError,
      Map<String, Object?> values});

  @override
  $FicheContextCopyWith<$Res>? get context;
  @override
  $EmergencyInfoCopyWith<$Res>? get emergency;
}

/// @nodoc
class __$FicheCopyWithImpl<$Res> implements _$FicheCopyWith<$Res> {
  __$FicheCopyWithImpl(this._self, this._then);

  final _Fiche _self;
  final $Res Function(_Fiche) _then;

  /// Create a copy of Fiche
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? localId = null,
    Object? reference = null,
    Object? schemaId = null,
    Object? status = null,
    Object? syncState = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? authorName = null,
    Object? context = freezed,
    Object? emergency = freezed,
    Object? serverId = freezed,
    Object? syncError = freezed,
    Object? values = null,
  }) {
    return _then(_Fiche(
      localId: null == localId
          ? _self.localId
          : localId // ignore: cast_nullable_to_non_nullable
              as String,
      reference: null == reference
          ? _self.reference
          : reference // ignore: cast_nullable_to_non_nullable
              as String,
      schemaId: null == schemaId
          ? _self.schemaId
          : schemaId // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as FicheStatus,
      syncState: null == syncState
          ? _self.syncState
          : syncState // ignore: cast_nullable_to_non_nullable
              as FicheSyncState,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      authorName: null == authorName
          ? _self.authorName
          : authorName // ignore: cast_nullable_to_non_nullable
              as String,
      context: freezed == context
          ? _self.context
          : context // ignore: cast_nullable_to_non_nullable
              as FicheContext?,
      emergency: freezed == emergency
          ? _self.emergency
          : emergency // ignore: cast_nullable_to_non_nullable
              as EmergencyInfo?,
      serverId: freezed == serverId
          ? _self.serverId
          : serverId // ignore: cast_nullable_to_non_nullable
              as String?,
      syncError: freezed == syncError
          ? _self.syncError
          : syncError // ignore: cast_nullable_to_non_nullable
              as String?,
      values: null == values
          ? _self._values
          : values // ignore: cast_nullable_to_non_nullable
              as Map<String, Object?>,
    ));
  }

  /// Create a copy of Fiche
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FicheContextCopyWith<$Res>? get context {
    if (_self.context == null) {
      return null;
    }

    return $FicheContextCopyWith<$Res>(_self.context!, (value) {
      return _then(_self.copyWith(context: value));
    });
  }

  /// Create a copy of Fiche
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $EmergencyInfoCopyWith<$Res>? get emergency {
    if (_self.emergency == null) {
      return null;
    }

    return $EmergencyInfoCopyWith<$Res>(_self.emergency!, (value) {
      return _then(_self.copyWith(emergency: value));
    });
  }
}

// dart format on
