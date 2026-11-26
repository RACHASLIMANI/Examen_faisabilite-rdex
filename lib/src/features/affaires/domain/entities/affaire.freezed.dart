// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'affaire.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Affaire {
  String get code;
  String get title;
  String get agency;
  String get region;
  int get year;
  List<Site> get sites;

  /// Maître d'ouvrage (client) and operation title, when the source
  /// provides them (RDEX `AffaireResource`).
  String? get clientName;
  String? get operationTitle;

  /// Create a copy of Affaire
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AffaireCopyWith<Affaire> get copyWith =>
      _$AffaireCopyWithImpl<Affaire>(this as Affaire, _$identity);

  /// Serializes this Affaire to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Affaire &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.agency, agency) || other.agency == agency) &&
            (identical(other.region, region) || other.region == region) &&
            (identical(other.year, year) || other.year == year) &&
            const DeepCollectionEquality().equals(other.sites, sites) &&
            (identical(other.clientName, clientName) ||
                other.clientName == clientName) &&
            (identical(other.operationTitle, operationTitle) ||
                other.operationTitle == operationTitle));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      code,
      title,
      agency,
      region,
      year,
      const DeepCollectionEquality().hash(sites),
      clientName,
      operationTitle);

  @override
  String toString() {
    return 'Affaire(code: $code, title: $title, agency: $agency, region: $region, year: $year, sites: $sites, clientName: $clientName, operationTitle: $operationTitle)';
  }
}

/// @nodoc
abstract mixin class $AffaireCopyWith<$Res> {
  factory $AffaireCopyWith(Affaire value, $Res Function(Affaire) _then) =
      _$AffaireCopyWithImpl;
  @useResult
  $Res call(
      {String code,
      String title,
      String agency,
      String region,
      int year,
      List<Site> sites,
      String? clientName,
      String? operationTitle});
}

/// @nodoc
class _$AffaireCopyWithImpl<$Res> implements $AffaireCopyWith<$Res> {
  _$AffaireCopyWithImpl(this._self, this._then);

  final Affaire _self;
  final $Res Function(Affaire) _then;

  /// Create a copy of Affaire
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? title = null,
    Object? agency = null,
    Object? region = null,
    Object? year = null,
    Object? sites = null,
    Object? clientName = freezed,
    Object? operationTitle = freezed,
  }) {
    return _then(_self.copyWith(
      code: null == code
          ? _self.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      agency: null == agency
          ? _self.agency
          : agency // ignore: cast_nullable_to_non_nullable
              as String,
      region: null == region
          ? _self.region
          : region // ignore: cast_nullable_to_non_nullable
              as String,
      year: null == year
          ? _self.year
          : year // ignore: cast_nullable_to_non_nullable
              as int,
      sites: null == sites
          ? _self.sites
          : sites // ignore: cast_nullable_to_non_nullable
              as List<Site>,
      clientName: freezed == clientName
          ? _self.clientName
          : clientName // ignore: cast_nullable_to_non_nullable
              as String?,
      operationTitle: freezed == operationTitle
          ? _self.operationTitle
          : operationTitle // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [Affaire].
extension AffairePatterns on Affaire {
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
    TResult Function(_Affaire value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Affaire() when $default != null:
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
    TResult Function(_Affaire value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Affaire():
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
    TResult? Function(_Affaire value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Affaire() when $default != null:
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
            String code,
            String title,
            String agency,
            String region,
            int year,
            List<Site> sites,
            String? clientName,
            String? operationTitle)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Affaire() when $default != null:
        return $default(_that.code, _that.title, _that.agency, _that.region,
            _that.year, _that.sites, _that.clientName, _that.operationTitle);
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
            String code,
            String title,
            String agency,
            String region,
            int year,
            List<Site> sites,
            String? clientName,
            String? operationTitle)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Affaire():
        return $default(_that.code, _that.title, _that.agency, _that.region,
            _that.year, _that.sites, _that.clientName, _that.operationTitle);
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
            String code,
            String title,
            String agency,
            String region,
            int year,
            List<Site> sites,
            String? clientName,
            String? operationTitle)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Affaire() when $default != null:
        return $default(_that.code, _that.title, _that.agency, _that.region,
            _that.year, _that.sites, _that.clientName, _that.operationTitle);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Affaire extends Affaire {
  const _Affaire(
      {required this.code,
      required this.title,
      required this.agency,
      required this.region,
      required this.year,
      required final List<Site> sites,
      this.clientName,
      this.operationTitle})
      : _sites = sites,
        super._();
  factory _Affaire.fromJson(Map<String, dynamic> json) =>
      _$AffaireFromJson(json);

  @override
  final String code;
  @override
  final String title;
  @override
  final String agency;
  @override
  final String region;
  @override
  final int year;
  final List<Site> _sites;
  @override
  List<Site> get sites {
    if (_sites is EqualUnmodifiableListView) return _sites;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sites);
  }

  /// Maître d'ouvrage (client) and operation title, when the source
  /// provides them (RDEX `AffaireResource`).
  @override
  final String? clientName;
  @override
  final String? operationTitle;

  /// Create a copy of Affaire
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AffaireCopyWith<_Affaire> get copyWith =>
      __$AffaireCopyWithImpl<_Affaire>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$AffaireToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Affaire &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.agency, agency) || other.agency == agency) &&
            (identical(other.region, region) || other.region == region) &&
            (identical(other.year, year) || other.year == year) &&
            const DeepCollectionEquality().equals(other._sites, _sites) &&
            (identical(other.clientName, clientName) ||
                other.clientName == clientName) &&
            (identical(other.operationTitle, operationTitle) ||
                other.operationTitle == operationTitle));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      code,
      title,
      agency,
      region,
      year,
      const DeepCollectionEquality().hash(_sites),
      clientName,
      operationTitle);

  @override
  String toString() {
    return 'Affaire(code: $code, title: $title, agency: $agency, region: $region, year: $year, sites: $sites, clientName: $clientName, operationTitle: $operationTitle)';
  }
}

/// @nodoc
abstract mixin class _$AffaireCopyWith<$Res> implements $AffaireCopyWith<$Res> {
  factory _$AffaireCopyWith(_Affaire value, $Res Function(_Affaire) _then) =
      __$AffaireCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String code,
      String title,
      String agency,
      String region,
      int year,
      List<Site> sites,
      String? clientName,
      String? operationTitle});
}

/// @nodoc
class __$AffaireCopyWithImpl<$Res> implements _$AffaireCopyWith<$Res> {
  __$AffaireCopyWithImpl(this._self, this._then);

  final _Affaire _self;
  final $Res Function(_Affaire) _then;

  /// Create a copy of Affaire
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? code = null,
    Object? title = null,
    Object? agency = null,
    Object? region = null,
    Object? year = null,
    Object? sites = null,
    Object? clientName = freezed,
    Object? operationTitle = freezed,
  }) {
    return _then(_Affaire(
      code: null == code
          ? _self.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      agency: null == agency
          ? _self.agency
          : agency // ignore: cast_nullable_to_non_nullable
              as String,
      region: null == region
          ? _self.region
          : region // ignore: cast_nullable_to_non_nullable
              as String,
      year: null == year
          ? _self.year
          : year // ignore: cast_nullable_to_non_nullable
              as int,
      sites: null == sites
          ? _self._sites
          : sites // ignore: cast_nullable_to_non_nullable
              as List<Site>,
      clientName: freezed == clientName
          ? _self.clientName
          : clientName // ignore: cast_nullable_to_non_nullable
              as String?,
      operationTitle: freezed == operationTitle
          ? _self.operationTitle
          : operationTitle // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$Site {
  String get code;
  String get affaireCode;
  String get address;
  double? get latitude;
  double? get longitude;

  /// Create a copy of Site
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SiteCopyWith<Site> get copyWith =>
      _$SiteCopyWithImpl<Site>(this as Site, _$identity);

  /// Serializes this Site to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Site &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.affaireCode, affaireCode) ||
                other.affaireCode == affaireCode) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, code, affaireCode, address, latitude, longitude);

  @override
  String toString() {
    return 'Site(code: $code, affaireCode: $affaireCode, address: $address, latitude: $latitude, longitude: $longitude)';
  }
}

/// @nodoc
abstract mixin class $SiteCopyWith<$Res> {
  factory $SiteCopyWith(Site value, $Res Function(Site) _then) =
      _$SiteCopyWithImpl;
  @useResult
  $Res call(
      {String code,
      String affaireCode,
      String address,
      double? latitude,
      double? longitude});
}

/// @nodoc
class _$SiteCopyWithImpl<$Res> implements $SiteCopyWith<$Res> {
  _$SiteCopyWithImpl(this._self, this._then);

  final Site _self;
  final $Res Function(Site) _then;

  /// Create a copy of Site
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? affaireCode = null,
    Object? address = null,
    Object? latitude = freezed,
    Object? longitude = freezed,
  }) {
    return _then(_self.copyWith(
      code: null == code
          ? _self.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      affaireCode: null == affaireCode
          ? _self.affaireCode
          : affaireCode // ignore: cast_nullable_to_non_nullable
              as String,
      address: null == address
          ? _self.address
          : address // ignore: cast_nullable_to_non_nullable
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

/// Adds pattern-matching-related methods to [Site].
extension SitePatterns on Site {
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
    TResult Function(_Site value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Site() when $default != null:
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
    TResult Function(_Site value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Site():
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
    TResult? Function(_Site value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Site() when $default != null:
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
    TResult Function(String code, String affaireCode, String address,
            double? latitude, double? longitude)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Site() when $default != null:
        return $default(_that.code, _that.affaireCode, _that.address,
            _that.latitude, _that.longitude);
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
    TResult Function(String code, String affaireCode, String address,
            double? latitude, double? longitude)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Site():
        return $default(_that.code, _that.affaireCode, _that.address,
            _that.latitude, _that.longitude);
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
    TResult? Function(String code, String affaireCode, String address,
            double? latitude, double? longitude)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Site() when $default != null:
        return $default(_that.code, _that.affaireCode, _that.address,
            _that.latitude, _that.longitude);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Site implements Site {
  const _Site(
      {required this.code,
      required this.affaireCode,
      required this.address,
      this.latitude,
      this.longitude});
  factory _Site.fromJson(Map<String, dynamic> json) => _$SiteFromJson(json);

  @override
  final String code;
  @override
  final String affaireCode;
  @override
  final String address;
  @override
  final double? latitude;
  @override
  final double? longitude;

  /// Create a copy of Site
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SiteCopyWith<_Site> get copyWith =>
      __$SiteCopyWithImpl<_Site>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SiteToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Site &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.affaireCode, affaireCode) ||
                other.affaireCode == affaireCode) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, code, affaireCode, address, latitude, longitude);

  @override
  String toString() {
    return 'Site(code: $code, affaireCode: $affaireCode, address: $address, latitude: $latitude, longitude: $longitude)';
  }
}

/// @nodoc
abstract mixin class _$SiteCopyWith<$Res> implements $SiteCopyWith<$Res> {
  factory _$SiteCopyWith(_Site value, $Res Function(_Site) _then) =
      __$SiteCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String code,
      String affaireCode,
      String address,
      double? latitude,
      double? longitude});
}

/// @nodoc
class __$SiteCopyWithImpl<$Res> implements _$SiteCopyWith<$Res> {
  __$SiteCopyWithImpl(this._self, this._then);

  final _Site _self;
  final $Res Function(_Site) _then;

  /// Create a copy of Site
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? code = null,
    Object? affaireCode = null,
    Object? address = null,
    Object? latitude = freezed,
    Object? longitude = freezed,
  }) {
    return _then(_Site(
      code: null == code
          ? _self.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      affaireCode: null == affaireCode
          ? _self.affaireCode
          : affaireCode // ignore: cast_nullable_to_non_nullable
              as String,
      address: null == address
          ? _self.address
          : address // ignore: cast_nullable_to_non_nullable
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

// dart format on
