// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'visite.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VisiteContext {
  String get affaireCode;
  String get siteCode;
  String? get affaireTitle;
  String? get operationTitle;
  String? get clientName;
  String? get structureName;
  String? get chargeAffaire;

  /// `RDEX_ouvrages.id` printed as "Réf. BRD" by the backend template.
  String? get refBrd;
  String? get siteAddress;

  /// Create a copy of VisiteContext
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VisiteContextCopyWith<VisiteContext> get copyWith =>
      _$VisiteContextCopyWithImpl<VisiteContext>(
          this as VisiteContext, _$identity);

  /// Serializes this VisiteContext to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VisiteContext &&
            (identical(other.affaireCode, affaireCode) ||
                other.affaireCode == affaireCode) &&
            (identical(other.siteCode, siteCode) ||
                other.siteCode == siteCode) &&
            (identical(other.affaireTitle, affaireTitle) ||
                other.affaireTitle == affaireTitle) &&
            (identical(other.operationTitle, operationTitle) ||
                other.operationTitle == operationTitle) &&
            (identical(other.clientName, clientName) ||
                other.clientName == clientName) &&
            (identical(other.structureName, structureName) ||
                other.structureName == structureName) &&
            (identical(other.chargeAffaire, chargeAffaire) ||
                other.chargeAffaire == chargeAffaire) &&
            (identical(other.refBrd, refBrd) || other.refBrd == refBrd) &&
            (identical(other.siteAddress, siteAddress) ||
                other.siteAddress == siteAddress));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      affaireCode,
      siteCode,
      affaireTitle,
      operationTitle,
      clientName,
      structureName,
      chargeAffaire,
      refBrd,
      siteAddress);

  @override
  String toString() {
    return 'VisiteContext(affaireCode: $affaireCode, siteCode: $siteCode, affaireTitle: $affaireTitle, operationTitle: $operationTitle, clientName: $clientName, structureName: $structureName, chargeAffaire: $chargeAffaire, refBrd: $refBrd, siteAddress: $siteAddress)';
  }
}

/// @nodoc
abstract mixin class $VisiteContextCopyWith<$Res> {
  factory $VisiteContextCopyWith(
          VisiteContext value, $Res Function(VisiteContext) _then) =
      _$VisiteContextCopyWithImpl;
  @useResult
  $Res call(
      {String affaireCode,
      String siteCode,
      String? affaireTitle,
      String? operationTitle,
      String? clientName,
      String? structureName,
      String? chargeAffaire,
      String? refBrd,
      String? siteAddress});
}

/// @nodoc
class _$VisiteContextCopyWithImpl<$Res>
    implements $VisiteContextCopyWith<$Res> {
  _$VisiteContextCopyWithImpl(this._self, this._then);

  final VisiteContext _self;
  final $Res Function(VisiteContext) _then;

  /// Create a copy of VisiteContext
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? affaireCode = null,
    Object? siteCode = null,
    Object? affaireTitle = freezed,
    Object? operationTitle = freezed,
    Object? clientName = freezed,
    Object? structureName = freezed,
    Object? chargeAffaire = freezed,
    Object? refBrd = freezed,
    Object? siteAddress = freezed,
  }) {
    return _then(_self.copyWith(
      affaireCode: null == affaireCode
          ? _self.affaireCode
          : affaireCode // ignore: cast_nullable_to_non_nullable
              as String,
      siteCode: null == siteCode
          ? _self.siteCode
          : siteCode // ignore: cast_nullable_to_non_nullable
              as String,
      affaireTitle: freezed == affaireTitle
          ? _self.affaireTitle
          : affaireTitle // ignore: cast_nullable_to_non_nullable
              as String?,
      operationTitle: freezed == operationTitle
          ? _self.operationTitle
          : operationTitle // ignore: cast_nullable_to_non_nullable
              as String?,
      clientName: freezed == clientName
          ? _self.clientName
          : clientName // ignore: cast_nullable_to_non_nullable
              as String?,
      structureName: freezed == structureName
          ? _self.structureName
          : structureName // ignore: cast_nullable_to_non_nullable
              as String?,
      chargeAffaire: freezed == chargeAffaire
          ? _self.chargeAffaire
          : chargeAffaire // ignore: cast_nullable_to_non_nullable
              as String?,
      refBrd: freezed == refBrd
          ? _self.refBrd
          : refBrd // ignore: cast_nullable_to_non_nullable
              as String?,
      siteAddress: freezed == siteAddress
          ? _self.siteAddress
          : siteAddress // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [VisiteContext].
extension VisiteContextPatterns on VisiteContext {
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
    TResult Function(_VisiteContext value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VisiteContext() when $default != null:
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
    TResult Function(_VisiteContext value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisiteContext():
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
    TResult? Function(_VisiteContext value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisiteContext() when $default != null:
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
            String affaireCode,
            String siteCode,
            String? affaireTitle,
            String? operationTitle,
            String? clientName,
            String? structureName,
            String? chargeAffaire,
            String? refBrd,
            String? siteAddress)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VisiteContext() when $default != null:
        return $default(
            _that.affaireCode,
            _that.siteCode,
            _that.affaireTitle,
            _that.operationTitle,
            _that.clientName,
            _that.structureName,
            _that.chargeAffaire,
            _that.refBrd,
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
    TResult Function(
            String affaireCode,
            String siteCode,
            String? affaireTitle,
            String? operationTitle,
            String? clientName,
            String? structureName,
            String? chargeAffaire,
            String? refBrd,
            String? siteAddress)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisiteContext():
        return $default(
            _that.affaireCode,
            _that.siteCode,
            _that.affaireTitle,
            _that.operationTitle,
            _that.clientName,
            _that.structureName,
            _that.chargeAffaire,
            _that.refBrd,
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
    TResult? Function(
            String affaireCode,
            String siteCode,
            String? affaireTitle,
            String? operationTitle,
            String? clientName,
            String? structureName,
            String? chargeAffaire,
            String? refBrd,
            String? siteAddress)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisiteContext() when $default != null:
        return $default(
            _that.affaireCode,
            _that.siteCode,
            _that.affaireTitle,
            _that.operationTitle,
            _that.clientName,
            _that.structureName,
            _that.chargeAffaire,
            _that.refBrd,
            _that.siteAddress);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _VisiteContext implements VisiteContext {
  const _VisiteContext(
      {required this.affaireCode,
      required this.siteCode,
      this.affaireTitle,
      this.operationTitle,
      this.clientName,
      this.structureName,
      this.chargeAffaire,
      this.refBrd,
      this.siteAddress});
  factory _VisiteContext.fromJson(Map<String, dynamic> json) =>
      _$VisiteContextFromJson(json);

  @override
  final String affaireCode;
  @override
  final String siteCode;
  @override
  final String? affaireTitle;
  @override
  final String? operationTitle;
  @override
  final String? clientName;
  @override
  final String? structureName;
  @override
  final String? chargeAffaire;

  /// `RDEX_ouvrages.id` printed as "Réf. BRD" by the backend template.
  @override
  final String? refBrd;
  @override
  final String? siteAddress;

  /// Create a copy of VisiteContext
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VisiteContextCopyWith<_VisiteContext> get copyWith =>
      __$VisiteContextCopyWithImpl<_VisiteContext>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$VisiteContextToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VisiteContext &&
            (identical(other.affaireCode, affaireCode) ||
                other.affaireCode == affaireCode) &&
            (identical(other.siteCode, siteCode) ||
                other.siteCode == siteCode) &&
            (identical(other.affaireTitle, affaireTitle) ||
                other.affaireTitle == affaireTitle) &&
            (identical(other.operationTitle, operationTitle) ||
                other.operationTitle == operationTitle) &&
            (identical(other.clientName, clientName) ||
                other.clientName == clientName) &&
            (identical(other.structureName, structureName) ||
                other.structureName == structureName) &&
            (identical(other.chargeAffaire, chargeAffaire) ||
                other.chargeAffaire == chargeAffaire) &&
            (identical(other.refBrd, refBrd) || other.refBrd == refBrd) &&
            (identical(other.siteAddress, siteAddress) ||
                other.siteAddress == siteAddress));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      affaireCode,
      siteCode,
      affaireTitle,
      operationTitle,
      clientName,
      structureName,
      chargeAffaire,
      refBrd,
      siteAddress);

  @override
  String toString() {
    return 'VisiteContext(affaireCode: $affaireCode, siteCode: $siteCode, affaireTitle: $affaireTitle, operationTitle: $operationTitle, clientName: $clientName, structureName: $structureName, chargeAffaire: $chargeAffaire, refBrd: $refBrd, siteAddress: $siteAddress)';
  }
}

/// @nodoc
abstract mixin class _$VisiteContextCopyWith<$Res>
    implements $VisiteContextCopyWith<$Res> {
  factory _$VisiteContextCopyWith(
          _VisiteContext value, $Res Function(_VisiteContext) _then) =
      __$VisiteContextCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String affaireCode,
      String siteCode,
      String? affaireTitle,
      String? operationTitle,
      String? clientName,
      String? structureName,
      String? chargeAffaire,
      String? refBrd,
      String? siteAddress});
}

/// @nodoc
class __$VisiteContextCopyWithImpl<$Res>
    implements _$VisiteContextCopyWith<$Res> {
  __$VisiteContextCopyWithImpl(this._self, this._then);

  final _VisiteContext _self;
  final $Res Function(_VisiteContext) _then;

  /// Create a copy of VisiteContext
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? affaireCode = null,
    Object? siteCode = null,
    Object? affaireTitle = freezed,
    Object? operationTitle = freezed,
    Object? clientName = freezed,
    Object? structureName = freezed,
    Object? chargeAffaire = freezed,
    Object? refBrd = freezed,
    Object? siteAddress = freezed,
  }) {
    return _then(_VisiteContext(
      affaireCode: null == affaireCode
          ? _self.affaireCode
          : affaireCode // ignore: cast_nullable_to_non_nullable
              as String,
      siteCode: null == siteCode
          ? _self.siteCode
          : siteCode // ignore: cast_nullable_to_non_nullable
              as String,
      affaireTitle: freezed == affaireTitle
          ? _self.affaireTitle
          : affaireTitle // ignore: cast_nullable_to_non_nullable
              as String?,
      operationTitle: freezed == operationTitle
          ? _self.operationTitle
          : operationTitle // ignore: cast_nullable_to_non_nullable
              as String?,
      clientName: freezed == clientName
          ? _self.clientName
          : clientName // ignore: cast_nullable_to_non_nullable
              as String?,
      structureName: freezed == structureName
          ? _self.structureName
          : structureName // ignore: cast_nullable_to_non_nullable
              as String?,
      chargeAffaire: freezed == chargeAffaire
          ? _self.chargeAffaire
          : chargeAffaire // ignore: cast_nullable_to_non_nullable
              as String?,
      refBrd: freezed == refBrd
          ? _self.refBrd
          : refBrd // ignore: cast_nullable_to_non_nullable
              as String?,
      siteAddress: freezed == siteAddress
          ? _self.siteAddress
          : siteAddress // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$VisiteHeader {
  DateTime? get dateDebut;
  DateTime? get dateFin;

  /// "HH:MM" (`dureeVisite`).
  String? get dureeVisite;
  String? get latitude;
  String? get longitude;

  /// Distance site – CDE in km (`distance`, accepted by update only).
  String? get distance;

  /// `coordinatesRecontrees` (contraintes rencontrées), filled only when
  /// [contraintesRencontreesOuiNon] is `'1'`.
  String get contraintesRencontrees;

  /// `'1'` / `'0'` — local UX; not a separate backend field.
  String? get contraintesRencontreesOuiNon;
  String get refLettreCommande;
  String get autreRecueilInformations;
  String get autreObservation;
  String get autrePerspectif;
  String get commentaire1;
  String get commentaire2;

  /// Create a copy of VisiteHeader
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VisiteHeaderCopyWith<VisiteHeader> get copyWith =>
      _$VisiteHeaderCopyWithImpl<VisiteHeader>(
          this as VisiteHeader, _$identity);

  /// Serializes this VisiteHeader to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VisiteHeader &&
            (identical(other.dateDebut, dateDebut) ||
                other.dateDebut == dateDebut) &&
            (identical(other.dateFin, dateFin) || other.dateFin == dateFin) &&
            (identical(other.dureeVisite, dureeVisite) ||
                other.dureeVisite == dureeVisite) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.distance, distance) ||
                other.distance == distance) &&
            (identical(other.contraintesRencontrees, contraintesRencontrees) ||
                other.contraintesRencontrees == contraintesRencontrees) &&
            (identical(other.contraintesRencontreesOuiNon,
                    contraintesRencontreesOuiNon) ||
                other.contraintesRencontreesOuiNon ==
                    contraintesRencontreesOuiNon) &&
            (identical(other.refLettreCommande, refLettreCommande) ||
                other.refLettreCommande == refLettreCommande) &&
            (identical(
                    other.autreRecueilInformations, autreRecueilInformations) ||
                other.autreRecueilInformations == autreRecueilInformations) &&
            (identical(other.autreObservation, autreObservation) ||
                other.autreObservation == autreObservation) &&
            (identical(other.autrePerspectif, autrePerspectif) ||
                other.autrePerspectif == autrePerspectif) &&
            (identical(other.commentaire1, commentaire1) ||
                other.commentaire1 == commentaire1) &&
            (identical(other.commentaire2, commentaire2) ||
                other.commentaire2 == commentaire2));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      dateDebut,
      dateFin,
      dureeVisite,
      latitude,
      longitude,
      distance,
      contraintesRencontrees,
      contraintesRencontreesOuiNon,
      refLettreCommande,
      autreRecueilInformations,
      autreObservation,
      autrePerspectif,
      commentaire1,
      commentaire2);

  @override
  String toString() {
    return 'VisiteHeader(dateDebut: $dateDebut, dateFin: $dateFin, dureeVisite: $dureeVisite, latitude: $latitude, longitude: $longitude, distance: $distance, contraintesRencontrees: $contraintesRencontrees, contraintesRencontreesOuiNon: $contraintesRencontreesOuiNon, refLettreCommande: $refLettreCommande, autreRecueilInformations: $autreRecueilInformations, autreObservation: $autreObservation, autrePerspectif: $autrePerspectif, commentaire1: $commentaire1, commentaire2: $commentaire2)';
  }
}

/// @nodoc
abstract mixin class $VisiteHeaderCopyWith<$Res> {
  factory $VisiteHeaderCopyWith(
          VisiteHeader value, $Res Function(VisiteHeader) _then) =
      _$VisiteHeaderCopyWithImpl;
  @useResult
  $Res call(
      {DateTime? dateDebut,
      DateTime? dateFin,
      String? dureeVisite,
      String? latitude,
      String? longitude,
      String? distance,
      String contraintesRencontrees,
      String? contraintesRencontreesOuiNon,
      String refLettreCommande,
      String autreRecueilInformations,
      String autreObservation,
      String autrePerspectif,
      String commentaire1,
      String commentaire2});
}

/// @nodoc
class _$VisiteHeaderCopyWithImpl<$Res> implements $VisiteHeaderCopyWith<$Res> {
  _$VisiteHeaderCopyWithImpl(this._self, this._then);

  final VisiteHeader _self;
  final $Res Function(VisiteHeader) _then;

  /// Create a copy of VisiteHeader
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dateDebut = freezed,
    Object? dateFin = freezed,
    Object? dureeVisite = freezed,
    Object? latitude = freezed,
    Object? longitude = freezed,
    Object? distance = freezed,
    Object? contraintesRencontrees = null,
    Object? contraintesRencontreesOuiNon = freezed,
    Object? refLettreCommande = null,
    Object? autreRecueilInformations = null,
    Object? autreObservation = null,
    Object? autrePerspectif = null,
    Object? commentaire1 = null,
    Object? commentaire2 = null,
  }) {
    return _then(_self.copyWith(
      dateDebut: freezed == dateDebut
          ? _self.dateDebut
          : dateDebut // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      dateFin: freezed == dateFin
          ? _self.dateFin
          : dateFin // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      dureeVisite: freezed == dureeVisite
          ? _self.dureeVisite
          : dureeVisite // ignore: cast_nullable_to_non_nullable
              as String?,
      latitude: freezed == latitude
          ? _self.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as String?,
      longitude: freezed == longitude
          ? _self.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as String?,
      distance: freezed == distance
          ? _self.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as String?,
      contraintesRencontrees: null == contraintesRencontrees
          ? _self.contraintesRencontrees
          : contraintesRencontrees // ignore: cast_nullable_to_non_nullable
              as String,
      contraintesRencontreesOuiNon: freezed == contraintesRencontreesOuiNon
          ? _self.contraintesRencontreesOuiNon
          : contraintesRencontreesOuiNon // ignore: cast_nullable_to_non_nullable
              as String?,
      refLettreCommande: null == refLettreCommande
          ? _self.refLettreCommande
          : refLettreCommande // ignore: cast_nullable_to_non_nullable
              as String,
      autreRecueilInformations: null == autreRecueilInformations
          ? _self.autreRecueilInformations
          : autreRecueilInformations // ignore: cast_nullable_to_non_nullable
              as String,
      autreObservation: null == autreObservation
          ? _self.autreObservation
          : autreObservation // ignore: cast_nullable_to_non_nullable
              as String,
      autrePerspectif: null == autrePerspectif
          ? _self.autrePerspectif
          : autrePerspectif // ignore: cast_nullable_to_non_nullable
              as String,
      commentaire1: null == commentaire1
          ? _self.commentaire1
          : commentaire1 // ignore: cast_nullable_to_non_nullable
              as String,
      commentaire2: null == commentaire2
          ? _self.commentaire2
          : commentaire2 // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [VisiteHeader].
extension VisiteHeaderPatterns on VisiteHeader {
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
    TResult Function(_VisiteHeader value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VisiteHeader() when $default != null:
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
    TResult Function(_VisiteHeader value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisiteHeader():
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
    TResult? Function(_VisiteHeader value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisiteHeader() when $default != null:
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
            DateTime? dateDebut,
            DateTime? dateFin,
            String? dureeVisite,
            String? latitude,
            String? longitude,
            String? distance,
            String contraintesRencontrees,
            String? contraintesRencontreesOuiNon,
            String refLettreCommande,
            String autreRecueilInformations,
            String autreObservation,
            String autrePerspectif,
            String commentaire1,
            String commentaire2)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VisiteHeader() when $default != null:
        return $default(
            _that.dateDebut,
            _that.dateFin,
            _that.dureeVisite,
            _that.latitude,
            _that.longitude,
            _that.distance,
            _that.contraintesRencontrees,
            _that.contraintesRencontreesOuiNon,
            _that.refLettreCommande,
            _that.autreRecueilInformations,
            _that.autreObservation,
            _that.autrePerspectif,
            _that.commentaire1,
            _that.commentaire2);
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
            DateTime? dateDebut,
            DateTime? dateFin,
            String? dureeVisite,
            String? latitude,
            String? longitude,
            String? distance,
            String contraintesRencontrees,
            String? contraintesRencontreesOuiNon,
            String refLettreCommande,
            String autreRecueilInformations,
            String autreObservation,
            String autrePerspectif,
            String commentaire1,
            String commentaire2)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisiteHeader():
        return $default(
            _that.dateDebut,
            _that.dateFin,
            _that.dureeVisite,
            _that.latitude,
            _that.longitude,
            _that.distance,
            _that.contraintesRencontrees,
            _that.contraintesRencontreesOuiNon,
            _that.refLettreCommande,
            _that.autreRecueilInformations,
            _that.autreObservation,
            _that.autrePerspectif,
            _that.commentaire1,
            _that.commentaire2);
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
            DateTime? dateDebut,
            DateTime? dateFin,
            String? dureeVisite,
            String? latitude,
            String? longitude,
            String? distance,
            String contraintesRencontrees,
            String? contraintesRencontreesOuiNon,
            String refLettreCommande,
            String autreRecueilInformations,
            String autreObservation,
            String autrePerspectif,
            String commentaire1,
            String commentaire2)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisiteHeader() when $default != null:
        return $default(
            _that.dateDebut,
            _that.dateFin,
            _that.dureeVisite,
            _that.latitude,
            _that.longitude,
            _that.distance,
            _that.contraintesRencontrees,
            _that.contraintesRencontreesOuiNon,
            _that.refLettreCommande,
            _that.autreRecueilInformations,
            _that.autreObservation,
            _that.autrePerspectif,
            _that.commentaire1,
            _that.commentaire2);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _VisiteHeader implements VisiteHeader {
  const _VisiteHeader(
      {this.dateDebut,
      this.dateFin,
      this.dureeVisite,
      this.latitude,
      this.longitude,
      this.distance,
      this.contraintesRencontrees = '',
      this.contraintesRencontreesOuiNon,
      this.refLettreCommande = '',
      this.autreRecueilInformations = '',
      this.autreObservation = '',
      this.autrePerspectif = '',
      this.commentaire1 = '',
      this.commentaire2 = ''});
  factory _VisiteHeader.fromJson(Map<String, dynamic> json) =>
      _$VisiteHeaderFromJson(json);

  @override
  final DateTime? dateDebut;
  @override
  final DateTime? dateFin;

  /// "HH:MM" (`dureeVisite`).
  @override
  final String? dureeVisite;
  @override
  final String? latitude;
  @override
  final String? longitude;

  /// Distance site – CDE in km (`distance`, accepted by update only).
  @override
  final String? distance;

  /// `coordinatesRecontrees` (contraintes rencontrées), filled only when
  /// [contraintesRencontreesOuiNon] is `'1'`.
  @override
  @JsonKey()
  final String contraintesRencontrees;

  /// `'1'` / `'0'` — local UX; not a separate backend field.
  @override
  final String? contraintesRencontreesOuiNon;
  @override
  @JsonKey()
  final String refLettreCommande;
  @override
  @JsonKey()
  final String autreRecueilInformations;
  @override
  @JsonKey()
  final String autreObservation;
  @override
  @JsonKey()
  final String autrePerspectif;
  @override
  @JsonKey()
  final String commentaire1;
  @override
  @JsonKey()
  final String commentaire2;

  /// Create a copy of VisiteHeader
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VisiteHeaderCopyWith<_VisiteHeader> get copyWith =>
      __$VisiteHeaderCopyWithImpl<_VisiteHeader>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$VisiteHeaderToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VisiteHeader &&
            (identical(other.dateDebut, dateDebut) ||
                other.dateDebut == dateDebut) &&
            (identical(other.dateFin, dateFin) || other.dateFin == dateFin) &&
            (identical(other.dureeVisite, dureeVisite) ||
                other.dureeVisite == dureeVisite) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.distance, distance) ||
                other.distance == distance) &&
            (identical(other.contraintesRencontrees, contraintesRencontrees) ||
                other.contraintesRencontrees == contraintesRencontrees) &&
            (identical(other.contraintesRencontreesOuiNon,
                    contraintesRencontreesOuiNon) ||
                other.contraintesRencontreesOuiNon ==
                    contraintesRencontreesOuiNon) &&
            (identical(other.refLettreCommande, refLettreCommande) ||
                other.refLettreCommande == refLettreCommande) &&
            (identical(
                    other.autreRecueilInformations, autreRecueilInformations) ||
                other.autreRecueilInformations == autreRecueilInformations) &&
            (identical(other.autreObservation, autreObservation) ||
                other.autreObservation == autreObservation) &&
            (identical(other.autrePerspectif, autrePerspectif) ||
                other.autrePerspectif == autrePerspectif) &&
            (identical(other.commentaire1, commentaire1) ||
                other.commentaire1 == commentaire1) &&
            (identical(other.commentaire2, commentaire2) ||
                other.commentaire2 == commentaire2));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      dateDebut,
      dateFin,
      dureeVisite,
      latitude,
      longitude,
      distance,
      contraintesRencontrees,
      contraintesRencontreesOuiNon,
      refLettreCommande,
      autreRecueilInformations,
      autreObservation,
      autrePerspectif,
      commentaire1,
      commentaire2);

  @override
  String toString() {
    return 'VisiteHeader(dateDebut: $dateDebut, dateFin: $dateFin, dureeVisite: $dureeVisite, latitude: $latitude, longitude: $longitude, distance: $distance, contraintesRencontrees: $contraintesRencontrees, contraintesRencontreesOuiNon: $contraintesRencontreesOuiNon, refLettreCommande: $refLettreCommande, autreRecueilInformations: $autreRecueilInformations, autreObservation: $autreObservation, autrePerspectif: $autrePerspectif, commentaire1: $commentaire1, commentaire2: $commentaire2)';
  }
}

/// @nodoc
abstract mixin class _$VisiteHeaderCopyWith<$Res>
    implements $VisiteHeaderCopyWith<$Res> {
  factory _$VisiteHeaderCopyWith(
          _VisiteHeader value, $Res Function(_VisiteHeader) _then) =
      __$VisiteHeaderCopyWithImpl;
  @override
  @useResult
  $Res call(
      {DateTime? dateDebut,
      DateTime? dateFin,
      String? dureeVisite,
      String? latitude,
      String? longitude,
      String? distance,
      String contraintesRencontrees,
      String? contraintesRencontreesOuiNon,
      String refLettreCommande,
      String autreRecueilInformations,
      String autreObservation,
      String autrePerspectif,
      String commentaire1,
      String commentaire2});
}

/// @nodoc
class __$VisiteHeaderCopyWithImpl<$Res>
    implements _$VisiteHeaderCopyWith<$Res> {
  __$VisiteHeaderCopyWithImpl(this._self, this._then);

  final _VisiteHeader _self;
  final $Res Function(_VisiteHeader) _then;

  /// Create a copy of VisiteHeader
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? dateDebut = freezed,
    Object? dateFin = freezed,
    Object? dureeVisite = freezed,
    Object? latitude = freezed,
    Object? longitude = freezed,
    Object? distance = freezed,
    Object? contraintesRencontrees = null,
    Object? contraintesRencontreesOuiNon = freezed,
    Object? refLettreCommande = null,
    Object? autreRecueilInformations = null,
    Object? autreObservation = null,
    Object? autrePerspectif = null,
    Object? commentaire1 = null,
    Object? commentaire2 = null,
  }) {
    return _then(_VisiteHeader(
      dateDebut: freezed == dateDebut
          ? _self.dateDebut
          : dateDebut // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      dateFin: freezed == dateFin
          ? _self.dateFin
          : dateFin // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      dureeVisite: freezed == dureeVisite
          ? _self.dureeVisite
          : dureeVisite // ignore: cast_nullable_to_non_nullable
              as String?,
      latitude: freezed == latitude
          ? _self.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as String?,
      longitude: freezed == longitude
          ? _self.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as String?,
      distance: freezed == distance
          ? _self.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as String?,
      contraintesRencontrees: null == contraintesRencontrees
          ? _self.contraintesRencontrees
          : contraintesRencontrees // ignore: cast_nullable_to_non_nullable
              as String,
      contraintesRencontreesOuiNon: freezed == contraintesRencontreesOuiNon
          ? _self.contraintesRencontreesOuiNon
          : contraintesRencontreesOuiNon // ignore: cast_nullable_to_non_nullable
              as String?,
      refLettreCommande: null == refLettreCommande
          ? _self.refLettreCommande
          : refLettreCommande // ignore: cast_nullable_to_non_nullable
              as String,
      autreRecueilInformations: null == autreRecueilInformations
          ? _self.autreRecueilInformations
          : autreRecueilInformations // ignore: cast_nullable_to_non_nullable
              as String,
      autreObservation: null == autreObservation
          ? _self.autreObservation
          : autreObservation // ignore: cast_nullable_to_non_nullable
              as String,
      autrePerspectif: null == autrePerspectif
          ? _self.autrePerspectif
          : autrePerspectif // ignore: cast_nullable_to_non_nullable
              as String,
      commentaire1: null == commentaire1
          ? _self.commentaire1
          : commentaire1 // ignore: cast_nullable_to_non_nullable
              as String,
      commentaire2: null == commentaire2
          ? _self.commentaire2
          : commentaire2 // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
mixin _$VisitePresence {
  String get nomPrenom;
  String get organisme;
  String get fonction;
  String get coordonnees;
  String get email;
  String get tel;

  /// Create a copy of VisitePresence
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VisitePresenceCopyWith<VisitePresence> get copyWith =>
      _$VisitePresenceCopyWithImpl<VisitePresence>(
          this as VisitePresence, _$identity);

  /// Serializes this VisitePresence to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VisitePresence &&
            (identical(other.nomPrenom, nomPrenom) ||
                other.nomPrenom == nomPrenom) &&
            (identical(other.organisme, organisme) ||
                other.organisme == organisme) &&
            (identical(other.fonction, fonction) ||
                other.fonction == fonction) &&
            (identical(other.coordonnees, coordonnees) ||
                other.coordonnees == coordonnees) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.tel, tel) || other.tel == tel));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, nomPrenom, organisme, fonction, coordonnees, email, tel);

  @override
  String toString() {
    return 'VisitePresence(nomPrenom: $nomPrenom, organisme: $organisme, fonction: $fonction, coordonnees: $coordonnees, email: $email, tel: $tel)';
  }
}

/// @nodoc
abstract mixin class $VisitePresenceCopyWith<$Res> {
  factory $VisitePresenceCopyWith(
          VisitePresence value, $Res Function(VisitePresence) _then) =
      _$VisitePresenceCopyWithImpl;
  @useResult
  $Res call(
      {String nomPrenom,
      String organisme,
      String fonction,
      String coordonnees,
      String email,
      String tel});
}

/// @nodoc
class _$VisitePresenceCopyWithImpl<$Res>
    implements $VisitePresenceCopyWith<$Res> {
  _$VisitePresenceCopyWithImpl(this._self, this._then);

  final VisitePresence _self;
  final $Res Function(VisitePresence) _then;

  /// Create a copy of VisitePresence
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? nomPrenom = null,
    Object? organisme = null,
    Object? fonction = null,
    Object? coordonnees = null,
    Object? email = null,
    Object? tel = null,
  }) {
    return _then(_self.copyWith(
      nomPrenom: null == nomPrenom
          ? _self.nomPrenom
          : nomPrenom // ignore: cast_nullable_to_non_nullable
              as String,
      organisme: null == organisme
          ? _self.organisme
          : organisme // ignore: cast_nullable_to_non_nullable
              as String,
      fonction: null == fonction
          ? _self.fonction
          : fonction // ignore: cast_nullable_to_non_nullable
              as String,
      coordonnees: null == coordonnees
          ? _self.coordonnees
          : coordonnees // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      tel: null == tel
          ? _self.tel
          : tel // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [VisitePresence].
extension VisitePresencePatterns on VisitePresence {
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
    TResult Function(_VisitePresence value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VisitePresence() when $default != null:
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
    TResult Function(_VisitePresence value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisitePresence():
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
    TResult? Function(_VisitePresence value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisitePresence() when $default != null:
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
    TResult Function(String nomPrenom, String organisme, String fonction,
            String coordonnees, String email, String tel)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VisitePresence() when $default != null:
        return $default(_that.nomPrenom, _that.organisme, _that.fonction,
            _that.coordonnees, _that.email, _that.tel);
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
    TResult Function(String nomPrenom, String organisme, String fonction,
            String coordonnees, String email, String tel)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisitePresence():
        return $default(_that.nomPrenom, _that.organisme, _that.fonction,
            _that.coordonnees, _that.email, _that.tel);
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
    TResult? Function(String nomPrenom, String organisme, String fonction,
            String coordonnees, String email, String tel)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisitePresence() when $default != null:
        return $default(_that.nomPrenom, _that.organisme, _that.fonction,
            _that.coordonnees, _that.email, _that.tel);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _VisitePresence implements VisitePresence {
  const _VisitePresence(
      {this.nomPrenom = '',
      this.organisme = '',
      this.fonction = '',
      this.coordonnees = '',
      this.email = '',
      this.tel = ''});
  factory _VisitePresence.fromJson(Map<String, dynamic> json) =>
      _$VisitePresenceFromJson(json);

  @override
  @JsonKey()
  final String nomPrenom;
  @override
  @JsonKey()
  final String organisme;
  @override
  @JsonKey()
  final String fonction;
  @override
  @JsonKey()
  final String coordonnees;
  @override
  @JsonKey()
  final String email;
  @override
  @JsonKey()
  final String tel;

  /// Create a copy of VisitePresence
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VisitePresenceCopyWith<_VisitePresence> get copyWith =>
      __$VisitePresenceCopyWithImpl<_VisitePresence>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$VisitePresenceToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VisitePresence &&
            (identical(other.nomPrenom, nomPrenom) ||
                other.nomPrenom == nomPrenom) &&
            (identical(other.organisme, organisme) ||
                other.organisme == organisme) &&
            (identical(other.fonction, fonction) ||
                other.fonction == fonction) &&
            (identical(other.coordonnees, coordonnees) ||
                other.coordonnees == coordonnees) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.tel, tel) || other.tel == tel));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, nomPrenom, organisme, fonction, coordonnees, email, tel);

  @override
  String toString() {
    return 'VisitePresence(nomPrenom: $nomPrenom, organisme: $organisme, fonction: $fonction, coordonnees: $coordonnees, email: $email, tel: $tel)';
  }
}

/// @nodoc
abstract mixin class _$VisitePresenceCopyWith<$Res>
    implements $VisitePresenceCopyWith<$Res> {
  factory _$VisitePresenceCopyWith(
          _VisitePresence value, $Res Function(_VisitePresence) _then) =
      __$VisitePresenceCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String nomPrenom,
      String organisme,
      String fonction,
      String coordonnees,
      String email,
      String tel});
}

/// @nodoc
class __$VisitePresenceCopyWithImpl<$Res>
    implements _$VisitePresenceCopyWith<$Res> {
  __$VisitePresenceCopyWithImpl(this._self, this._then);

  final _VisitePresence _self;
  final $Res Function(_VisitePresence) _then;

  /// Create a copy of VisitePresence
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? nomPrenom = null,
    Object? organisme = null,
    Object? fonction = null,
    Object? coordonnees = null,
    Object? email = null,
    Object? tel = null,
  }) {
    return _then(_VisitePresence(
      nomPrenom: null == nomPrenom
          ? _self.nomPrenom
          : nomPrenom // ignore: cast_nullable_to_non_nullable
              as String,
      organisme: null == organisme
          ? _self.organisme
          : organisme // ignore: cast_nullable_to_non_nullable
              as String,
      fonction: null == fonction
          ? _self.fonction
          : fonction // ignore: cast_nullable_to_non_nullable
              as String,
      coordonnees: null == coordonnees
          ? _self.coordonnees
          : coordonnees // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      tel: null == tel
          ? _self.tel
          : tel // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
mixin _$VisiteBloc {
  String get designation;
  String get typologie;

  /// Emprise (m²) or linear length (ml) depending on the type.
  String get emprise;

  /// Number of levels (buildings) or height in ml (`niveauBloc`).
  String get niveauBloc;
  String get nombreBloc;
  String get typeBloc;
  String? get typeAutreOuvrage;

  /// Create a copy of VisiteBloc
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VisiteBlocCopyWith<VisiteBloc> get copyWith =>
      _$VisiteBlocCopyWithImpl<VisiteBloc>(this as VisiteBloc, _$identity);

  /// Serializes this VisiteBloc to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VisiteBloc &&
            (identical(other.designation, designation) ||
                other.designation == designation) &&
            (identical(other.typologie, typologie) ||
                other.typologie == typologie) &&
            (identical(other.emprise, emprise) || other.emprise == emprise) &&
            (identical(other.niveauBloc, niveauBloc) ||
                other.niveauBloc == niveauBloc) &&
            (identical(other.nombreBloc, nombreBloc) ||
                other.nombreBloc == nombreBloc) &&
            (identical(other.typeBloc, typeBloc) ||
                other.typeBloc == typeBloc) &&
            (identical(other.typeAutreOuvrage, typeAutreOuvrage) ||
                other.typeAutreOuvrage == typeAutreOuvrage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, designation, typologie, emprise,
      niveauBloc, nombreBloc, typeBloc, typeAutreOuvrage);

  @override
  String toString() {
    return 'VisiteBloc(designation: $designation, typologie: $typologie, emprise: $emprise, niveauBloc: $niveauBloc, nombreBloc: $nombreBloc, typeBloc: $typeBloc, typeAutreOuvrage: $typeAutreOuvrage)';
  }
}

/// @nodoc
abstract mixin class $VisiteBlocCopyWith<$Res> {
  factory $VisiteBlocCopyWith(
          VisiteBloc value, $Res Function(VisiteBloc) _then) =
      _$VisiteBlocCopyWithImpl;
  @useResult
  $Res call(
      {String designation,
      String typologie,
      String emprise,
      String niveauBloc,
      String nombreBloc,
      String typeBloc,
      String? typeAutreOuvrage});
}

/// @nodoc
class _$VisiteBlocCopyWithImpl<$Res> implements $VisiteBlocCopyWith<$Res> {
  _$VisiteBlocCopyWithImpl(this._self, this._then);

  final VisiteBloc _self;
  final $Res Function(VisiteBloc) _then;

  /// Create a copy of VisiteBloc
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? designation = null,
    Object? typologie = null,
    Object? emprise = null,
    Object? niveauBloc = null,
    Object? nombreBloc = null,
    Object? typeBloc = null,
    Object? typeAutreOuvrage = freezed,
  }) {
    return _then(_self.copyWith(
      designation: null == designation
          ? _self.designation
          : designation // ignore: cast_nullable_to_non_nullable
              as String,
      typologie: null == typologie
          ? _self.typologie
          : typologie // ignore: cast_nullable_to_non_nullable
              as String,
      emprise: null == emprise
          ? _self.emprise
          : emprise // ignore: cast_nullable_to_non_nullable
              as String,
      niveauBloc: null == niveauBloc
          ? _self.niveauBloc
          : niveauBloc // ignore: cast_nullable_to_non_nullable
              as String,
      nombreBloc: null == nombreBloc
          ? _self.nombreBloc
          : nombreBloc // ignore: cast_nullable_to_non_nullable
              as String,
      typeBloc: null == typeBloc
          ? _self.typeBloc
          : typeBloc // ignore: cast_nullable_to_non_nullable
              as String,
      typeAutreOuvrage: freezed == typeAutreOuvrage
          ? _self.typeAutreOuvrage
          : typeAutreOuvrage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [VisiteBloc].
extension VisiteBlocPatterns on VisiteBloc {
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
    TResult Function(_VisiteBloc value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VisiteBloc() when $default != null:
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
    TResult Function(_VisiteBloc value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisiteBloc():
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
    TResult? Function(_VisiteBloc value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisiteBloc() when $default != null:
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
            String designation,
            String typologie,
            String emprise,
            String niveauBloc,
            String nombreBloc,
            String typeBloc,
            String? typeAutreOuvrage)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VisiteBloc() when $default != null:
        return $default(
            _that.designation,
            _that.typologie,
            _that.emprise,
            _that.niveauBloc,
            _that.nombreBloc,
            _that.typeBloc,
            _that.typeAutreOuvrage);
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
            String designation,
            String typologie,
            String emprise,
            String niveauBloc,
            String nombreBloc,
            String typeBloc,
            String? typeAutreOuvrage)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisiteBloc():
        return $default(
            _that.designation,
            _that.typologie,
            _that.emprise,
            _that.niveauBloc,
            _that.nombreBloc,
            _that.typeBloc,
            _that.typeAutreOuvrage);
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
            String designation,
            String typologie,
            String emprise,
            String niveauBloc,
            String nombreBloc,
            String typeBloc,
            String? typeAutreOuvrage)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisiteBloc() when $default != null:
        return $default(
            _that.designation,
            _that.typologie,
            _that.emprise,
            _that.niveauBloc,
            _that.nombreBloc,
            _that.typeBloc,
            _that.typeAutreOuvrage);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _VisiteBloc implements VisiteBloc {
  const _VisiteBloc(
      {this.designation = '',
      this.typologie = '',
      this.emprise = '',
      this.niveauBloc = '',
      this.nombreBloc = '',
      this.typeBloc = BlocTypes.batiment,
      this.typeAutreOuvrage});
  factory _VisiteBloc.fromJson(Map<String, dynamic> json) =>
      _$VisiteBlocFromJson(json);

  @override
  @JsonKey()
  final String designation;
  @override
  @JsonKey()
  final String typologie;

  /// Emprise (m²) or linear length (ml) depending on the type.
  @override
  @JsonKey()
  final String emprise;

  /// Number of levels (buildings) or height in ml (`niveauBloc`).
  @override
  @JsonKey()
  final String niveauBloc;
  @override
  @JsonKey()
  final String nombreBloc;
  @override
  @JsonKey()
  final String typeBloc;
  @override
  final String? typeAutreOuvrage;

  /// Create a copy of VisiteBloc
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VisiteBlocCopyWith<_VisiteBloc> get copyWith =>
      __$VisiteBlocCopyWithImpl<_VisiteBloc>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$VisiteBlocToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VisiteBloc &&
            (identical(other.designation, designation) ||
                other.designation == designation) &&
            (identical(other.typologie, typologie) ||
                other.typologie == typologie) &&
            (identical(other.emprise, emprise) || other.emprise == emprise) &&
            (identical(other.niveauBloc, niveauBloc) ||
                other.niveauBloc == niveauBloc) &&
            (identical(other.nombreBloc, nombreBloc) ||
                other.nombreBloc == nombreBloc) &&
            (identical(other.typeBloc, typeBloc) ||
                other.typeBloc == typeBloc) &&
            (identical(other.typeAutreOuvrage, typeAutreOuvrage) ||
                other.typeAutreOuvrage == typeAutreOuvrage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, designation, typologie, emprise,
      niveauBloc, nombreBloc, typeBloc, typeAutreOuvrage);

  @override
  String toString() {
    return 'VisiteBloc(designation: $designation, typologie: $typologie, emprise: $emprise, niveauBloc: $niveauBloc, nombreBloc: $nombreBloc, typeBloc: $typeBloc, typeAutreOuvrage: $typeAutreOuvrage)';
  }
}

/// @nodoc
abstract mixin class _$VisiteBlocCopyWith<$Res>
    implements $VisiteBlocCopyWith<$Res> {
  factory _$VisiteBlocCopyWith(
          _VisiteBloc value, $Res Function(_VisiteBloc) _then) =
      __$VisiteBlocCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String designation,
      String typologie,
      String emprise,
      String niveauBloc,
      String nombreBloc,
      String typeBloc,
      String? typeAutreOuvrage});
}

/// @nodoc
class __$VisiteBlocCopyWithImpl<$Res> implements _$VisiteBlocCopyWith<$Res> {
  __$VisiteBlocCopyWithImpl(this._self, this._then);

  final _VisiteBloc _self;
  final $Res Function(_VisiteBloc) _then;

  /// Create a copy of VisiteBloc
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? designation = null,
    Object? typologie = null,
    Object? emprise = null,
    Object? niveauBloc = null,
    Object? nombreBloc = null,
    Object? typeBloc = null,
    Object? typeAutreOuvrage = freezed,
  }) {
    return _then(_VisiteBloc(
      designation: null == designation
          ? _self.designation
          : designation // ignore: cast_nullable_to_non_nullable
              as String,
      typologie: null == typologie
          ? _self.typologie
          : typologie // ignore: cast_nullable_to_non_nullable
              as String,
      emprise: null == emprise
          ? _self.emprise
          : emprise // ignore: cast_nullable_to_non_nullable
              as String,
      niveauBloc: null == niveauBloc
          ? _self.niveauBloc
          : niveauBloc // ignore: cast_nullable_to_non_nullable
              as String,
      nombreBloc: null == nombreBloc
          ? _self.nombreBloc
          : nombreBloc // ignore: cast_nullable_to_non_nullable
              as String,
      typeBloc: null == typeBloc
          ? _self.typeBloc
          : typeBloc // ignore: cast_nullable_to_non_nullable
              as String,
      typeAutreOuvrage: freezed == typeAutreOuvrage
          ? _self.typeAutreOuvrage
          : typeAutreOuvrage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$ChecklistAnswer {
  /// '1' = OUI / checked, '0' = NON / unchecked, null = not answered.
  String? get appreciation;
  String? get recueilInformations;
  String? get recommendations;
  String? get observations;
  String? get elementConcerne;
  String? get refLocalisation;

  /// Create a copy of ChecklistAnswer
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChecklistAnswerCopyWith<ChecklistAnswer> get copyWith =>
      _$ChecklistAnswerCopyWithImpl<ChecklistAnswer>(
          this as ChecklistAnswer, _$identity);

  /// Serializes this ChecklistAnswer to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChecklistAnswer &&
            (identical(other.appreciation, appreciation) ||
                other.appreciation == appreciation) &&
            (identical(other.recueilInformations, recueilInformations) ||
                other.recueilInformations == recueilInformations) &&
            (identical(other.recommendations, recommendations) ||
                other.recommendations == recommendations) &&
            (identical(other.observations, observations) ||
                other.observations == observations) &&
            (identical(other.elementConcerne, elementConcerne) ||
                other.elementConcerne == elementConcerne) &&
            (identical(other.refLocalisation, refLocalisation) ||
                other.refLocalisation == refLocalisation));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      appreciation,
      recueilInformations,
      recommendations,
      observations,
      elementConcerne,
      refLocalisation);

  @override
  String toString() {
    return 'ChecklistAnswer(appreciation: $appreciation, recueilInformations: $recueilInformations, recommendations: $recommendations, observations: $observations, elementConcerne: $elementConcerne, refLocalisation: $refLocalisation)';
  }
}

/// @nodoc
abstract mixin class $ChecklistAnswerCopyWith<$Res> {
  factory $ChecklistAnswerCopyWith(
          ChecklistAnswer value, $Res Function(ChecklistAnswer) _then) =
      _$ChecklistAnswerCopyWithImpl;
  @useResult
  $Res call(
      {String? appreciation,
      String? recueilInformations,
      String? recommendations,
      String? observations,
      String? elementConcerne,
      String? refLocalisation});
}

/// @nodoc
class _$ChecklistAnswerCopyWithImpl<$Res>
    implements $ChecklistAnswerCopyWith<$Res> {
  _$ChecklistAnswerCopyWithImpl(this._self, this._then);

  final ChecklistAnswer _self;
  final $Res Function(ChecklistAnswer) _then;

  /// Create a copy of ChecklistAnswer
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? appreciation = freezed,
    Object? recueilInformations = freezed,
    Object? recommendations = freezed,
    Object? observations = freezed,
    Object? elementConcerne = freezed,
    Object? refLocalisation = freezed,
  }) {
    return _then(_self.copyWith(
      appreciation: freezed == appreciation
          ? _self.appreciation
          : appreciation // ignore: cast_nullable_to_non_nullable
              as String?,
      recueilInformations: freezed == recueilInformations
          ? _self.recueilInformations
          : recueilInformations // ignore: cast_nullable_to_non_nullable
              as String?,
      recommendations: freezed == recommendations
          ? _self.recommendations
          : recommendations // ignore: cast_nullable_to_non_nullable
              as String?,
      observations: freezed == observations
          ? _self.observations
          : observations // ignore: cast_nullable_to_non_nullable
              as String?,
      elementConcerne: freezed == elementConcerne
          ? _self.elementConcerne
          : elementConcerne // ignore: cast_nullable_to_non_nullable
              as String?,
      refLocalisation: freezed == refLocalisation
          ? _self.refLocalisation
          : refLocalisation // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [ChecklistAnswer].
extension ChecklistAnswerPatterns on ChecklistAnswer {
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
    TResult Function(_ChecklistAnswer value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ChecklistAnswer() when $default != null:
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
    TResult Function(_ChecklistAnswer value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChecklistAnswer():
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
    TResult? Function(_ChecklistAnswer value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChecklistAnswer() when $default != null:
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
            String? appreciation,
            String? recueilInformations,
            String? recommendations,
            String? observations,
            String? elementConcerne,
            String? refLocalisation)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ChecklistAnswer() when $default != null:
        return $default(
            _that.appreciation,
            _that.recueilInformations,
            _that.recommendations,
            _that.observations,
            _that.elementConcerne,
            _that.refLocalisation);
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
            String? appreciation,
            String? recueilInformations,
            String? recommendations,
            String? observations,
            String? elementConcerne,
            String? refLocalisation)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChecklistAnswer():
        return $default(
            _that.appreciation,
            _that.recueilInformations,
            _that.recommendations,
            _that.observations,
            _that.elementConcerne,
            _that.refLocalisation);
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
            String? appreciation,
            String? recueilInformations,
            String? recommendations,
            String? observations,
            String? elementConcerne,
            String? refLocalisation)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChecklistAnswer() when $default != null:
        return $default(
            _that.appreciation,
            _that.recueilInformations,
            _that.recommendations,
            _that.observations,
            _that.elementConcerne,
            _that.refLocalisation);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _ChecklistAnswer implements ChecklistAnswer {
  const _ChecklistAnswer(
      {this.appreciation,
      this.recueilInformations,
      this.recommendations,
      this.observations,
      this.elementConcerne,
      this.refLocalisation});
  factory _ChecklistAnswer.fromJson(Map<String, dynamic> json) =>
      _$ChecklistAnswerFromJson(json);

  /// '1' = OUI / checked, '0' = NON / unchecked, null = not answered.
  @override
  final String? appreciation;
  @override
  final String? recueilInformations;
  @override
  final String? recommendations;
  @override
  final String? observations;
  @override
  final String? elementConcerne;
  @override
  final String? refLocalisation;

  /// Create a copy of ChecklistAnswer
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ChecklistAnswerCopyWith<_ChecklistAnswer> get copyWith =>
      __$ChecklistAnswerCopyWithImpl<_ChecklistAnswer>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ChecklistAnswerToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ChecklistAnswer &&
            (identical(other.appreciation, appreciation) ||
                other.appreciation == appreciation) &&
            (identical(other.recueilInformations, recueilInformations) ||
                other.recueilInformations == recueilInformations) &&
            (identical(other.recommendations, recommendations) ||
                other.recommendations == recommendations) &&
            (identical(other.observations, observations) ||
                other.observations == observations) &&
            (identical(other.elementConcerne, elementConcerne) ||
                other.elementConcerne == elementConcerne) &&
            (identical(other.refLocalisation, refLocalisation) ||
                other.refLocalisation == refLocalisation));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      appreciation,
      recueilInformations,
      recommendations,
      observations,
      elementConcerne,
      refLocalisation);

  @override
  String toString() {
    return 'ChecklistAnswer(appreciation: $appreciation, recueilInformations: $recueilInformations, recommendations: $recommendations, observations: $observations, elementConcerne: $elementConcerne, refLocalisation: $refLocalisation)';
  }
}

/// @nodoc
abstract mixin class _$ChecklistAnswerCopyWith<$Res>
    implements $ChecklistAnswerCopyWith<$Res> {
  factory _$ChecklistAnswerCopyWith(
          _ChecklistAnswer value, $Res Function(_ChecklistAnswer) _then) =
      __$ChecklistAnswerCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String? appreciation,
      String? recueilInformations,
      String? recommendations,
      String? observations,
      String? elementConcerne,
      String? refLocalisation});
}

/// @nodoc
class __$ChecklistAnswerCopyWithImpl<$Res>
    implements _$ChecklistAnswerCopyWith<$Res> {
  __$ChecklistAnswerCopyWithImpl(this._self, this._then);

  final _ChecklistAnswer _self;
  final $Res Function(_ChecklistAnswer) _then;

  /// Create a copy of ChecklistAnswer
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? appreciation = freezed,
    Object? recueilInformations = freezed,
    Object? recommendations = freezed,
    Object? observations = freezed,
    Object? elementConcerne = freezed,
    Object? refLocalisation = freezed,
  }) {
    return _then(_ChecklistAnswer(
      appreciation: freezed == appreciation
          ? _self.appreciation
          : appreciation // ignore: cast_nullable_to_non_nullable
              as String?,
      recueilInformations: freezed == recueilInformations
          ? _self.recueilInformations
          : recueilInformations // ignore: cast_nullable_to_non_nullable
              as String?,
      recommendations: freezed == recommendations
          ? _self.recommendations
          : recommendations // ignore: cast_nullable_to_non_nullable
              as String?,
      observations: freezed == observations
          ? _self.observations
          : observations // ignore: cast_nullable_to_non_nullable
              as String?,
      elementConcerne: freezed == elementConcerne
          ? _self.elementConcerne
          : elementConcerne // ignore: cast_nullable_to_non_nullable
              as String?,
      refLocalisation: freezed == refLocalisation
          ? _self.refLocalisation
          : refLocalisation // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$VisitePhoto {
  /// File kept in the app documents directory (taken on this device).
  String? get localPath;

  /// `previewUrl` / `previewUrl1` of an already uploaded photo.
  String? get remoteUrl;

  /// True when the server copy must be replaced or removed at next send.
  bool get changed;

  /// Create a copy of VisitePhoto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VisitePhotoCopyWith<VisitePhoto> get copyWith =>
      _$VisitePhotoCopyWithImpl<VisitePhoto>(this as VisitePhoto, _$identity);

  /// Serializes this VisitePhoto to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VisitePhoto &&
            (identical(other.localPath, localPath) ||
                other.localPath == localPath) &&
            (identical(other.remoteUrl, remoteUrl) ||
                other.remoteUrl == remoteUrl) &&
            (identical(other.changed, changed) || other.changed == changed));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, localPath, remoteUrl, changed);

  @override
  String toString() {
    return 'VisitePhoto(localPath: $localPath, remoteUrl: $remoteUrl, changed: $changed)';
  }
}

/// @nodoc
abstract mixin class $VisitePhotoCopyWith<$Res> {
  factory $VisitePhotoCopyWith(
          VisitePhoto value, $Res Function(VisitePhoto) _then) =
      _$VisitePhotoCopyWithImpl;
  @useResult
  $Res call({String? localPath, String? remoteUrl, bool changed});
}

/// @nodoc
class _$VisitePhotoCopyWithImpl<$Res> implements $VisitePhotoCopyWith<$Res> {
  _$VisitePhotoCopyWithImpl(this._self, this._then);

  final VisitePhoto _self;
  final $Res Function(VisitePhoto) _then;

  /// Create a copy of VisitePhoto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? localPath = freezed,
    Object? remoteUrl = freezed,
    Object? changed = null,
  }) {
    return _then(_self.copyWith(
      localPath: freezed == localPath
          ? _self.localPath
          : localPath // ignore: cast_nullable_to_non_nullable
              as String?,
      remoteUrl: freezed == remoteUrl
          ? _self.remoteUrl
          : remoteUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      changed: null == changed
          ? _self.changed
          : changed // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [VisitePhoto].
extension VisitePhotoPatterns on VisitePhoto {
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
    TResult Function(_VisitePhoto value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VisitePhoto() when $default != null:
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
    TResult Function(_VisitePhoto value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisitePhoto():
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
    TResult? Function(_VisitePhoto value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisitePhoto() when $default != null:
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
    TResult Function(String? localPath, String? remoteUrl, bool changed)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VisitePhoto() when $default != null:
        return $default(_that.localPath, _that.remoteUrl, _that.changed);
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
    TResult Function(String? localPath, String? remoteUrl, bool changed)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisitePhoto():
        return $default(_that.localPath, _that.remoteUrl, _that.changed);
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
    TResult? Function(String? localPath, String? remoteUrl, bool changed)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisitePhoto() when $default != null:
        return $default(_that.localPath, _that.remoteUrl, _that.changed);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _VisitePhoto extends VisitePhoto {
  const _VisitePhoto({this.localPath, this.remoteUrl, this.changed = false})
      : super._();
  factory _VisitePhoto.fromJson(Map<String, dynamic> json) =>
      _$VisitePhotoFromJson(json);

  /// File kept in the app documents directory (taken on this device).
  @override
  final String? localPath;

  /// `previewUrl` / `previewUrl1` of an already uploaded photo.
  @override
  final String? remoteUrl;

  /// True when the server copy must be replaced or removed at next send.
  @override
  @JsonKey()
  final bool changed;

  /// Create a copy of VisitePhoto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VisitePhotoCopyWith<_VisitePhoto> get copyWith =>
      __$VisitePhotoCopyWithImpl<_VisitePhoto>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$VisitePhotoToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VisitePhoto &&
            (identical(other.localPath, localPath) ||
                other.localPath == localPath) &&
            (identical(other.remoteUrl, remoteUrl) ||
                other.remoteUrl == remoteUrl) &&
            (identical(other.changed, changed) || other.changed == changed));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, localPath, remoteUrl, changed);

  @override
  String toString() {
    return 'VisitePhoto(localPath: $localPath, remoteUrl: $remoteUrl, changed: $changed)';
  }
}

/// @nodoc
abstract mixin class _$VisitePhotoCopyWith<$Res>
    implements $VisitePhotoCopyWith<$Res> {
  factory _$VisitePhotoCopyWith(
          _VisitePhoto value, $Res Function(_VisitePhoto) _then) =
      __$VisitePhotoCopyWithImpl;
  @override
  @useResult
  $Res call({String? localPath, String? remoteUrl, bool changed});
}

/// @nodoc
class __$VisitePhotoCopyWithImpl<$Res> implements _$VisitePhotoCopyWith<$Res> {
  __$VisitePhotoCopyWithImpl(this._self, this._then);

  final _VisitePhoto _self;
  final $Res Function(_VisitePhoto) _then;

  /// Create a copy of VisitePhoto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? localPath = freezed,
    Object? remoteUrl = freezed,
    Object? changed = null,
  }) {
    return _then(_VisitePhoto(
      localPath: freezed == localPath
          ? _self.localPath
          : localPath // ignore: cast_nullable_to_non_nullable
              as String?,
      remoteUrl: freezed == remoteUrl
          ? _self.remoteUrl
          : remoteUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      changed: null == changed
          ? _self.changed
          : changed // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
mixin _$VisiteDraft {
  /// Local identifier, stable across sends.
  String get localId;
  VisiteContext get context;
  DateTime get createdAt;
  DateTime get updatedAt;
  int get numeroVisite;
  VisiteHeader get header;
  List<VisitePresence> get presences;
  List<VisiteBloc> get blocs;

  /// Always 21 rows (see `ChecklistCatalog`).
  List<ChecklistAnswer> get checklist;
  VisitePhoto get photo1;
  VisitePhoto get photo2;

  /// Plain server id (`RDEX_visites.id`) once created.
  int? get serverId;

  /// Laravel-encrypted id required by edit/update/delete/validate routes.
  String? get encryptId;
  VisiteStatus get status;
  VisiteSyncState get syncState;

  /// Server or network message of the last failed send.
  String? get syncError;
  DateTime? get lastSyncedAt;
  String? get dateValidationIngenieur;
  String? get validationIngenieurName;
  String? get dateReponseDirecteur;
  String? get validationDirecteurName;
  String? get commentairesDirecteur;

  /// Director checklist (5 rows, read-only on mobile).
  List<ChecklistAnswer> get checklistDirecteur;

  /// `TR` / `TNR` / `TINST` … of the affair (read-only).
  String? get recevabiliteCode;

  /// Server ids of the affair/site recorded just BEFORE `store` was
  /// called. Persisted so a retry after a lost response adopts the record
  /// the first attempt created instead of creating a duplicate (the
  /// backend has no idempotency key). Null when no creation is pending.
  List<int>? get createKnownIds;

  /// Whether the pending creation is a new version (central opinion
  /// `Défavorable`) rather than the first visit.
  bool get createAsNewVersion;

  /// Local number `VP-AAAA-NNNN`, unique per engineer and year.
  String? get numeroLocal;

  /// Temporary affair reference `URG-AAAA-NNN` of an emergency report
  /// (created without an existing affair). Kept after linking.
  String? get urgenceRef;

  /// Validation requested while offline, sent by the synchronization.
  bool get validationPending;

  /// Create a copy of VisiteDraft
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VisiteDraftCopyWith<VisiteDraft> get copyWith =>
      _$VisiteDraftCopyWithImpl<VisiteDraft>(this as VisiteDraft, _$identity);

  /// Serializes this VisiteDraft to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VisiteDraft &&
            (identical(other.localId, localId) || other.localId == localId) &&
            (identical(other.context, context) || other.context == context) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.numeroVisite, numeroVisite) ||
                other.numeroVisite == numeroVisite) &&
            (identical(other.header, header) || other.header == header) &&
            const DeepCollectionEquality().equals(other.presences, presences) &&
            const DeepCollectionEquality().equals(other.blocs, blocs) &&
            const DeepCollectionEquality().equals(other.checklist, checklist) &&
            (identical(other.photo1, photo1) || other.photo1 == photo1) &&
            (identical(other.photo2, photo2) || other.photo2 == photo2) &&
            (identical(other.serverId, serverId) ||
                other.serverId == serverId) &&
            (identical(other.encryptId, encryptId) ||
                other.encryptId == encryptId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.syncState, syncState) ||
                other.syncState == syncState) &&
            (identical(other.syncError, syncError) ||
                other.syncError == syncError) &&
            (identical(other.lastSyncedAt, lastSyncedAt) ||
                other.lastSyncedAt == lastSyncedAt) &&
            (identical(
                    other.dateValidationIngenieur, dateValidationIngenieur) ||
                other.dateValidationIngenieur == dateValidationIngenieur) &&
            (identical(
                    other.validationIngenieurName, validationIngenieurName) ||
                other.validationIngenieurName == validationIngenieurName) &&
            (identical(other.dateReponseDirecteur, dateReponseDirecteur) ||
                other.dateReponseDirecteur == dateReponseDirecteur) &&
            (identical(
                    other.validationDirecteurName, validationDirecteurName) ||
                other.validationDirecteurName == validationDirecteurName) &&
            (identical(other.commentairesDirecteur, commentairesDirecteur) ||
                other.commentairesDirecteur == commentairesDirecteur) &&
            const DeepCollectionEquality()
                .equals(other.checklistDirecteur, checklistDirecteur) &&
            (identical(other.recevabiliteCode, recevabiliteCode) ||
                other.recevabiliteCode == recevabiliteCode) &&
            const DeepCollectionEquality()
                .equals(other.createKnownIds, createKnownIds) &&
            (identical(other.createAsNewVersion, createAsNewVersion) ||
                other.createAsNewVersion == createAsNewVersion) &&
            (identical(other.numeroLocal, numeroLocal) ||
                other.numeroLocal == numeroLocal) &&
            (identical(other.urgenceRef, urgenceRef) ||
                other.urgenceRef == urgenceRef) &&
            (identical(other.validationPending, validationPending) ||
                other.validationPending == validationPending));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        localId,
        context,
        createdAt,
        updatedAt,
        numeroVisite,
        header,
        const DeepCollectionEquality().hash(presences),
        const DeepCollectionEquality().hash(blocs),
        const DeepCollectionEquality().hash(checklist),
        photo1,
        photo2,
        serverId,
        encryptId,
        status,
        syncState,
        syncError,
        lastSyncedAt,
        dateValidationIngenieur,
        validationIngenieurName,
        dateReponseDirecteur,
        validationDirecteurName,
        commentairesDirecteur,
        const DeepCollectionEquality().hash(checklistDirecteur),
        recevabiliteCode,
        const DeepCollectionEquality().hash(createKnownIds),
        createAsNewVersion,
        numeroLocal,
        urgenceRef,
        validationPending
      ]);

  @override
  String toString() {
    return 'VisiteDraft(localId: $localId, context: $context, createdAt: $createdAt, updatedAt: $updatedAt, numeroVisite: $numeroVisite, header: $header, presences: $presences, blocs: $blocs, checklist: $checklist, photo1: $photo1, photo2: $photo2, serverId: $serverId, encryptId: $encryptId, status: $status, syncState: $syncState, syncError: $syncError, lastSyncedAt: $lastSyncedAt, dateValidationIngenieur: $dateValidationIngenieur, validationIngenieurName: $validationIngenieurName, dateReponseDirecteur: $dateReponseDirecteur, validationDirecteurName: $validationDirecteurName, commentairesDirecteur: $commentairesDirecteur, checklistDirecteur: $checklistDirecteur, recevabiliteCode: $recevabiliteCode, createKnownIds: $createKnownIds, createAsNewVersion: $createAsNewVersion, numeroLocal: $numeroLocal, urgenceRef: $urgenceRef, validationPending: $validationPending)';
  }
}

/// @nodoc
abstract mixin class $VisiteDraftCopyWith<$Res> {
  factory $VisiteDraftCopyWith(
          VisiteDraft value, $Res Function(VisiteDraft) _then) =
      _$VisiteDraftCopyWithImpl;
  @useResult
  $Res call(
      {String localId,
      VisiteContext context,
      DateTime createdAt,
      DateTime updatedAt,
      int numeroVisite,
      VisiteHeader header,
      List<VisitePresence> presences,
      List<VisiteBloc> blocs,
      List<ChecklistAnswer> checklist,
      VisitePhoto photo1,
      VisitePhoto photo2,
      int? serverId,
      String? encryptId,
      VisiteStatus status,
      VisiteSyncState syncState,
      String? syncError,
      DateTime? lastSyncedAt,
      String? dateValidationIngenieur,
      String? validationIngenieurName,
      String? dateReponseDirecteur,
      String? validationDirecteurName,
      String? commentairesDirecteur,
      List<ChecklistAnswer> checklistDirecteur,
      String? recevabiliteCode,
      List<int>? createKnownIds,
      bool createAsNewVersion,
      String? numeroLocal,
      String? urgenceRef,
      bool validationPending});

  $VisiteContextCopyWith<$Res> get context;
  $VisiteHeaderCopyWith<$Res> get header;
  $VisitePhotoCopyWith<$Res> get photo1;
  $VisitePhotoCopyWith<$Res> get photo2;
}

/// @nodoc
class _$VisiteDraftCopyWithImpl<$Res> implements $VisiteDraftCopyWith<$Res> {
  _$VisiteDraftCopyWithImpl(this._self, this._then);

  final VisiteDraft _self;
  final $Res Function(VisiteDraft) _then;

  /// Create a copy of VisiteDraft
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? localId = null,
    Object? context = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? numeroVisite = null,
    Object? header = null,
    Object? presences = null,
    Object? blocs = null,
    Object? checklist = null,
    Object? photo1 = null,
    Object? photo2 = null,
    Object? serverId = freezed,
    Object? encryptId = freezed,
    Object? status = null,
    Object? syncState = null,
    Object? syncError = freezed,
    Object? lastSyncedAt = freezed,
    Object? dateValidationIngenieur = freezed,
    Object? validationIngenieurName = freezed,
    Object? dateReponseDirecteur = freezed,
    Object? validationDirecteurName = freezed,
    Object? commentairesDirecteur = freezed,
    Object? checklistDirecteur = null,
    Object? recevabiliteCode = freezed,
    Object? createKnownIds = freezed,
    Object? createAsNewVersion = null,
    Object? numeroLocal = freezed,
    Object? urgenceRef = freezed,
    Object? validationPending = null,
  }) {
    return _then(_self.copyWith(
      localId: null == localId
          ? _self.localId
          : localId // ignore: cast_nullable_to_non_nullable
              as String,
      context: null == context
          ? _self.context
          : context // ignore: cast_nullable_to_non_nullable
              as VisiteContext,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      numeroVisite: null == numeroVisite
          ? _self.numeroVisite
          : numeroVisite // ignore: cast_nullable_to_non_nullable
              as int,
      header: null == header
          ? _self.header
          : header // ignore: cast_nullable_to_non_nullable
              as VisiteHeader,
      presences: null == presences
          ? _self.presences
          : presences // ignore: cast_nullable_to_non_nullable
              as List<VisitePresence>,
      blocs: null == blocs
          ? _self.blocs
          : blocs // ignore: cast_nullable_to_non_nullable
              as List<VisiteBloc>,
      checklist: null == checklist
          ? _self.checklist
          : checklist // ignore: cast_nullable_to_non_nullable
              as List<ChecklistAnswer>,
      photo1: null == photo1
          ? _self.photo1
          : photo1 // ignore: cast_nullable_to_non_nullable
              as VisitePhoto,
      photo2: null == photo2
          ? _self.photo2
          : photo2 // ignore: cast_nullable_to_non_nullable
              as VisitePhoto,
      serverId: freezed == serverId
          ? _self.serverId
          : serverId // ignore: cast_nullable_to_non_nullable
              as int?,
      encryptId: freezed == encryptId
          ? _self.encryptId
          : encryptId // ignore: cast_nullable_to_non_nullable
              as String?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as VisiteStatus,
      syncState: null == syncState
          ? _self.syncState
          : syncState // ignore: cast_nullable_to_non_nullable
              as VisiteSyncState,
      syncError: freezed == syncError
          ? _self.syncError
          : syncError // ignore: cast_nullable_to_non_nullable
              as String?,
      lastSyncedAt: freezed == lastSyncedAt
          ? _self.lastSyncedAt
          : lastSyncedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      dateValidationIngenieur: freezed == dateValidationIngenieur
          ? _self.dateValidationIngenieur
          : dateValidationIngenieur // ignore: cast_nullable_to_non_nullable
              as String?,
      validationIngenieurName: freezed == validationIngenieurName
          ? _self.validationIngenieurName
          : validationIngenieurName // ignore: cast_nullable_to_non_nullable
              as String?,
      dateReponseDirecteur: freezed == dateReponseDirecteur
          ? _self.dateReponseDirecteur
          : dateReponseDirecteur // ignore: cast_nullable_to_non_nullable
              as String?,
      validationDirecteurName: freezed == validationDirecteurName
          ? _self.validationDirecteurName
          : validationDirecteurName // ignore: cast_nullable_to_non_nullable
              as String?,
      commentairesDirecteur: freezed == commentairesDirecteur
          ? _self.commentairesDirecteur
          : commentairesDirecteur // ignore: cast_nullable_to_non_nullable
              as String?,
      checklistDirecteur: null == checklistDirecteur
          ? _self.checklistDirecteur
          : checklistDirecteur // ignore: cast_nullable_to_non_nullable
              as List<ChecklistAnswer>,
      recevabiliteCode: freezed == recevabiliteCode
          ? _self.recevabiliteCode
          : recevabiliteCode // ignore: cast_nullable_to_non_nullable
              as String?,
      createKnownIds: freezed == createKnownIds
          ? _self.createKnownIds
          : createKnownIds // ignore: cast_nullable_to_non_nullable
              as List<int>?,
      createAsNewVersion: null == createAsNewVersion
          ? _self.createAsNewVersion
          : createAsNewVersion // ignore: cast_nullable_to_non_nullable
              as bool,
      numeroLocal: freezed == numeroLocal
          ? _self.numeroLocal
          : numeroLocal // ignore: cast_nullable_to_non_nullable
              as String?,
      urgenceRef: freezed == urgenceRef
          ? _self.urgenceRef
          : urgenceRef // ignore: cast_nullable_to_non_nullable
              as String?,
      validationPending: null == validationPending
          ? _self.validationPending
          : validationPending // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }

  /// Create a copy of VisiteDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $VisiteContextCopyWith<$Res> get context {
    return $VisiteContextCopyWith<$Res>(_self.context, (value) {
      return _then(_self.copyWith(context: value));
    });
  }

  /// Create a copy of VisiteDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $VisiteHeaderCopyWith<$Res> get header {
    return $VisiteHeaderCopyWith<$Res>(_self.header, (value) {
      return _then(_self.copyWith(header: value));
    });
  }

  /// Create a copy of VisiteDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $VisitePhotoCopyWith<$Res> get photo1 {
    return $VisitePhotoCopyWith<$Res>(_self.photo1, (value) {
      return _then(_self.copyWith(photo1: value));
    });
  }

  /// Create a copy of VisiteDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $VisitePhotoCopyWith<$Res> get photo2 {
    return $VisitePhotoCopyWith<$Res>(_self.photo2, (value) {
      return _then(_self.copyWith(photo2: value));
    });
  }
}

/// Adds pattern-matching-related methods to [VisiteDraft].
extension VisiteDraftPatterns on VisiteDraft {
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
    TResult Function(_VisiteDraft value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VisiteDraft() when $default != null:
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
    TResult Function(_VisiteDraft value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisiteDraft():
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
    TResult? Function(_VisiteDraft value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisiteDraft() when $default != null:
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
            VisiteContext context,
            DateTime createdAt,
            DateTime updatedAt,
            int numeroVisite,
            VisiteHeader header,
            List<VisitePresence> presences,
            List<VisiteBloc> blocs,
            List<ChecklistAnswer> checklist,
            VisitePhoto photo1,
            VisitePhoto photo2,
            int? serverId,
            String? encryptId,
            VisiteStatus status,
            VisiteSyncState syncState,
            String? syncError,
            DateTime? lastSyncedAt,
            String? dateValidationIngenieur,
            String? validationIngenieurName,
            String? dateReponseDirecteur,
            String? validationDirecteurName,
            String? commentairesDirecteur,
            List<ChecklistAnswer> checklistDirecteur,
            String? recevabiliteCode,
            List<int>? createKnownIds,
            bool createAsNewVersion,
            String? numeroLocal,
            String? urgenceRef,
            bool validationPending)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VisiteDraft() when $default != null:
        return $default(
            _that.localId,
            _that.context,
            _that.createdAt,
            _that.updatedAt,
            _that.numeroVisite,
            _that.header,
            _that.presences,
            _that.blocs,
            _that.checklist,
            _that.photo1,
            _that.photo2,
            _that.serverId,
            _that.encryptId,
            _that.status,
            _that.syncState,
            _that.syncError,
            _that.lastSyncedAt,
            _that.dateValidationIngenieur,
            _that.validationIngenieurName,
            _that.dateReponseDirecteur,
            _that.validationDirecteurName,
            _that.commentairesDirecteur,
            _that.checklistDirecteur,
            _that.recevabiliteCode,
            _that.createKnownIds,
            _that.createAsNewVersion,
            _that.numeroLocal,
            _that.urgenceRef,
            _that.validationPending);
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
            VisiteContext context,
            DateTime createdAt,
            DateTime updatedAt,
            int numeroVisite,
            VisiteHeader header,
            List<VisitePresence> presences,
            List<VisiteBloc> blocs,
            List<ChecklistAnswer> checklist,
            VisitePhoto photo1,
            VisitePhoto photo2,
            int? serverId,
            String? encryptId,
            VisiteStatus status,
            VisiteSyncState syncState,
            String? syncError,
            DateTime? lastSyncedAt,
            String? dateValidationIngenieur,
            String? validationIngenieurName,
            String? dateReponseDirecteur,
            String? validationDirecteurName,
            String? commentairesDirecteur,
            List<ChecklistAnswer> checklistDirecteur,
            String? recevabiliteCode,
            List<int>? createKnownIds,
            bool createAsNewVersion,
            String? numeroLocal,
            String? urgenceRef,
            bool validationPending)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisiteDraft():
        return $default(
            _that.localId,
            _that.context,
            _that.createdAt,
            _that.updatedAt,
            _that.numeroVisite,
            _that.header,
            _that.presences,
            _that.blocs,
            _that.checklist,
            _that.photo1,
            _that.photo2,
            _that.serverId,
            _that.encryptId,
            _that.status,
            _that.syncState,
            _that.syncError,
            _that.lastSyncedAt,
            _that.dateValidationIngenieur,
            _that.validationIngenieurName,
            _that.dateReponseDirecteur,
            _that.validationDirecteurName,
            _that.commentairesDirecteur,
            _that.checklistDirecteur,
            _that.recevabiliteCode,
            _that.createKnownIds,
            _that.createAsNewVersion,
            _that.numeroLocal,
            _that.urgenceRef,
            _that.validationPending);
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
            VisiteContext context,
            DateTime createdAt,
            DateTime updatedAt,
            int numeroVisite,
            VisiteHeader header,
            List<VisitePresence> presences,
            List<VisiteBloc> blocs,
            List<ChecklistAnswer> checklist,
            VisitePhoto photo1,
            VisitePhoto photo2,
            int? serverId,
            String? encryptId,
            VisiteStatus status,
            VisiteSyncState syncState,
            String? syncError,
            DateTime? lastSyncedAt,
            String? dateValidationIngenieur,
            String? validationIngenieurName,
            String? dateReponseDirecteur,
            String? validationDirecteurName,
            String? commentairesDirecteur,
            List<ChecklistAnswer> checklistDirecteur,
            String? recevabiliteCode,
            List<int>? createKnownIds,
            bool createAsNewVersion,
            String? numeroLocal,
            String? urgenceRef,
            bool validationPending)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisiteDraft() when $default != null:
        return $default(
            _that.localId,
            _that.context,
            _that.createdAt,
            _that.updatedAt,
            _that.numeroVisite,
            _that.header,
            _that.presences,
            _that.blocs,
            _that.checklist,
            _that.photo1,
            _that.photo2,
            _that.serverId,
            _that.encryptId,
            _that.status,
            _that.syncState,
            _that.syncError,
            _that.lastSyncedAt,
            _that.dateValidationIngenieur,
            _that.validationIngenieurName,
            _that.dateReponseDirecteur,
            _that.validationDirecteurName,
            _that.commentairesDirecteur,
            _that.checklistDirecteur,
            _that.recevabiliteCode,
            _that.createKnownIds,
            _that.createAsNewVersion,
            _that.numeroLocal,
            _that.urgenceRef,
            _that.validationPending);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _VisiteDraft extends VisiteDraft {
  const _VisiteDraft(
      {required this.localId,
      required this.context,
      required this.createdAt,
      required this.updatedAt,
      this.numeroVisite = 1,
      this.header = const VisiteHeader(),
      final List<VisitePresence> presences = const <VisitePresence>[],
      final List<VisiteBloc> blocs = const <VisiteBloc>[],
      final List<ChecklistAnswer> checklist = const <ChecklistAnswer>[],
      this.photo1 = const VisitePhoto(),
      this.photo2 = const VisitePhoto(),
      this.serverId,
      this.encryptId,
      this.status = VisiteStatus.brouillon,
      this.syncState = VisiteSyncState.localOnly,
      this.syncError,
      this.lastSyncedAt,
      this.dateValidationIngenieur,
      this.validationIngenieurName,
      this.dateReponseDirecteur,
      this.validationDirecteurName,
      this.commentairesDirecteur,
      final List<ChecklistAnswer> checklistDirecteur =
          const <ChecklistAnswer>[],
      this.recevabiliteCode,
      final List<int>? createKnownIds,
      this.createAsNewVersion = false,
      this.numeroLocal,
      this.urgenceRef,
      this.validationPending = false})
      : _presences = presences,
        _blocs = blocs,
        _checklist = checklist,
        _checklistDirecteur = checklistDirecteur,
        _createKnownIds = createKnownIds,
        super._();
  factory _VisiteDraft.fromJson(Map<String, dynamic> json) =>
      _$VisiteDraftFromJson(json);

  /// Local identifier, stable across sends.
  @override
  final String localId;
  @override
  final VisiteContext context;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  @override
  @JsonKey()
  final int numeroVisite;
  @override
  @JsonKey()
  final VisiteHeader header;
  final List<VisitePresence> _presences;
  @override
  @JsonKey()
  List<VisitePresence> get presences {
    if (_presences is EqualUnmodifiableListView) return _presences;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_presences);
  }

  final List<VisiteBloc> _blocs;
  @override
  @JsonKey()
  List<VisiteBloc> get blocs {
    if (_blocs is EqualUnmodifiableListView) return _blocs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_blocs);
  }

  /// Always 21 rows (see `ChecklistCatalog`).
  final List<ChecklistAnswer> _checklist;

  /// Always 21 rows (see `ChecklistCatalog`).
  @override
  @JsonKey()
  List<ChecklistAnswer> get checklist {
    if (_checklist is EqualUnmodifiableListView) return _checklist;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_checklist);
  }

  @override
  @JsonKey()
  final VisitePhoto photo1;
  @override
  @JsonKey()
  final VisitePhoto photo2;

  /// Plain server id (`RDEX_visites.id`) once created.
  @override
  final int? serverId;

  /// Laravel-encrypted id required by edit/update/delete/validate routes.
  @override
  final String? encryptId;
  @override
  @JsonKey()
  final VisiteStatus status;
  @override
  @JsonKey()
  final VisiteSyncState syncState;

  /// Server or network message of the last failed send.
  @override
  final String? syncError;
  @override
  final DateTime? lastSyncedAt;
  @override
  final String? dateValidationIngenieur;
  @override
  final String? validationIngenieurName;
  @override
  final String? dateReponseDirecteur;
  @override
  final String? validationDirecteurName;
  @override
  final String? commentairesDirecteur;

  /// Director checklist (5 rows, read-only on mobile).
  final List<ChecklistAnswer> _checklistDirecteur;

  /// Director checklist (5 rows, read-only on mobile).
  @override
  @JsonKey()
  List<ChecklistAnswer> get checklistDirecteur {
    if (_checklistDirecteur is EqualUnmodifiableListView)
      return _checklistDirecteur;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_checklistDirecteur);
  }

  /// `TR` / `TNR` / `TINST` … of the affair (read-only).
  @override
  final String? recevabiliteCode;

  /// Server ids of the affair/site recorded just BEFORE `store` was
  /// called. Persisted so a retry after a lost response adopts the record
  /// the first attempt created instead of creating a duplicate (the
  /// backend has no idempotency key). Null when no creation is pending.
  final List<int>? _createKnownIds;

  /// Server ids of the affair/site recorded just BEFORE `store` was
  /// called. Persisted so a retry after a lost response adopts the record
  /// the first attempt created instead of creating a duplicate (the
  /// backend has no idempotency key). Null when no creation is pending.
  @override
  List<int>? get createKnownIds {
    final value = _createKnownIds;
    if (value == null) return null;
    if (_createKnownIds is EqualUnmodifiableListView) return _createKnownIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  /// Whether the pending creation is a new version (central opinion
  /// `Défavorable`) rather than the first visit.
  @override
  @JsonKey()
  final bool createAsNewVersion;

  /// Local number `VP-AAAA-NNNN`, unique per engineer and year.
  @override
  final String? numeroLocal;

  /// Temporary affair reference `URG-AAAA-NNN` of an emergency report
  /// (created without an existing affair). Kept after linking.
  @override
  final String? urgenceRef;

  /// Validation requested while offline, sent by the synchronization.
  @override
  @JsonKey()
  final bool validationPending;

  /// Create a copy of VisiteDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VisiteDraftCopyWith<_VisiteDraft> get copyWith =>
      __$VisiteDraftCopyWithImpl<_VisiteDraft>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$VisiteDraftToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VisiteDraft &&
            (identical(other.localId, localId) || other.localId == localId) &&
            (identical(other.context, context) || other.context == context) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.numeroVisite, numeroVisite) ||
                other.numeroVisite == numeroVisite) &&
            (identical(other.header, header) || other.header == header) &&
            const DeepCollectionEquality()
                .equals(other._presences, _presences) &&
            const DeepCollectionEquality().equals(other._blocs, _blocs) &&
            const DeepCollectionEquality()
                .equals(other._checklist, _checklist) &&
            (identical(other.photo1, photo1) || other.photo1 == photo1) &&
            (identical(other.photo2, photo2) || other.photo2 == photo2) &&
            (identical(other.serverId, serverId) ||
                other.serverId == serverId) &&
            (identical(other.encryptId, encryptId) ||
                other.encryptId == encryptId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.syncState, syncState) ||
                other.syncState == syncState) &&
            (identical(other.syncError, syncError) ||
                other.syncError == syncError) &&
            (identical(other.lastSyncedAt, lastSyncedAt) ||
                other.lastSyncedAt == lastSyncedAt) &&
            (identical(
                    other.dateValidationIngenieur, dateValidationIngenieur) ||
                other.dateValidationIngenieur == dateValidationIngenieur) &&
            (identical(
                    other.validationIngenieurName, validationIngenieurName) ||
                other.validationIngenieurName == validationIngenieurName) &&
            (identical(other.dateReponseDirecteur, dateReponseDirecteur) ||
                other.dateReponseDirecteur == dateReponseDirecteur) &&
            (identical(
                    other.validationDirecteurName, validationDirecteurName) ||
                other.validationDirecteurName == validationDirecteurName) &&
            (identical(other.commentairesDirecteur, commentairesDirecteur) ||
                other.commentairesDirecteur == commentairesDirecteur) &&
            const DeepCollectionEquality()
                .equals(other._checklistDirecteur, _checklistDirecteur) &&
            (identical(other.recevabiliteCode, recevabiliteCode) ||
                other.recevabiliteCode == recevabiliteCode) &&
            const DeepCollectionEquality()
                .equals(other._createKnownIds, _createKnownIds) &&
            (identical(other.createAsNewVersion, createAsNewVersion) ||
                other.createAsNewVersion == createAsNewVersion) &&
            (identical(other.numeroLocal, numeroLocal) ||
                other.numeroLocal == numeroLocal) &&
            (identical(other.urgenceRef, urgenceRef) ||
                other.urgenceRef == urgenceRef) &&
            (identical(other.validationPending, validationPending) ||
                other.validationPending == validationPending));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        localId,
        context,
        createdAt,
        updatedAt,
        numeroVisite,
        header,
        const DeepCollectionEquality().hash(_presences),
        const DeepCollectionEquality().hash(_blocs),
        const DeepCollectionEquality().hash(_checklist),
        photo1,
        photo2,
        serverId,
        encryptId,
        status,
        syncState,
        syncError,
        lastSyncedAt,
        dateValidationIngenieur,
        validationIngenieurName,
        dateReponseDirecteur,
        validationDirecteurName,
        commentairesDirecteur,
        const DeepCollectionEquality().hash(_checklistDirecteur),
        recevabiliteCode,
        const DeepCollectionEquality().hash(_createKnownIds),
        createAsNewVersion,
        numeroLocal,
        urgenceRef,
        validationPending
      ]);

  @override
  String toString() {
    return 'VisiteDraft(localId: $localId, context: $context, createdAt: $createdAt, updatedAt: $updatedAt, numeroVisite: $numeroVisite, header: $header, presences: $presences, blocs: $blocs, checklist: $checklist, photo1: $photo1, photo2: $photo2, serverId: $serverId, encryptId: $encryptId, status: $status, syncState: $syncState, syncError: $syncError, lastSyncedAt: $lastSyncedAt, dateValidationIngenieur: $dateValidationIngenieur, validationIngenieurName: $validationIngenieurName, dateReponseDirecteur: $dateReponseDirecteur, validationDirecteurName: $validationDirecteurName, commentairesDirecteur: $commentairesDirecteur, checklistDirecteur: $checklistDirecteur, recevabiliteCode: $recevabiliteCode, createKnownIds: $createKnownIds, createAsNewVersion: $createAsNewVersion, numeroLocal: $numeroLocal, urgenceRef: $urgenceRef, validationPending: $validationPending)';
  }
}

/// @nodoc
abstract mixin class _$VisiteDraftCopyWith<$Res>
    implements $VisiteDraftCopyWith<$Res> {
  factory _$VisiteDraftCopyWith(
          _VisiteDraft value, $Res Function(_VisiteDraft) _then) =
      __$VisiteDraftCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String localId,
      VisiteContext context,
      DateTime createdAt,
      DateTime updatedAt,
      int numeroVisite,
      VisiteHeader header,
      List<VisitePresence> presences,
      List<VisiteBloc> blocs,
      List<ChecklistAnswer> checklist,
      VisitePhoto photo1,
      VisitePhoto photo2,
      int? serverId,
      String? encryptId,
      VisiteStatus status,
      VisiteSyncState syncState,
      String? syncError,
      DateTime? lastSyncedAt,
      String? dateValidationIngenieur,
      String? validationIngenieurName,
      String? dateReponseDirecteur,
      String? validationDirecteurName,
      String? commentairesDirecteur,
      List<ChecklistAnswer> checklistDirecteur,
      String? recevabiliteCode,
      List<int>? createKnownIds,
      bool createAsNewVersion,
      String? numeroLocal,
      String? urgenceRef,
      bool validationPending});

  @override
  $VisiteContextCopyWith<$Res> get context;
  @override
  $VisiteHeaderCopyWith<$Res> get header;
  @override
  $VisitePhotoCopyWith<$Res> get photo1;
  @override
  $VisitePhotoCopyWith<$Res> get photo2;
}

/// @nodoc
class __$VisiteDraftCopyWithImpl<$Res> implements _$VisiteDraftCopyWith<$Res> {
  __$VisiteDraftCopyWithImpl(this._self, this._then);

  final _VisiteDraft _self;
  final $Res Function(_VisiteDraft) _then;

  /// Create a copy of VisiteDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? localId = null,
    Object? context = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? numeroVisite = null,
    Object? header = null,
    Object? presences = null,
    Object? blocs = null,
    Object? checklist = null,
    Object? photo1 = null,
    Object? photo2 = null,
    Object? serverId = freezed,
    Object? encryptId = freezed,
    Object? status = null,
    Object? syncState = null,
    Object? syncError = freezed,
    Object? lastSyncedAt = freezed,
    Object? dateValidationIngenieur = freezed,
    Object? validationIngenieurName = freezed,
    Object? dateReponseDirecteur = freezed,
    Object? validationDirecteurName = freezed,
    Object? commentairesDirecteur = freezed,
    Object? checklistDirecteur = null,
    Object? recevabiliteCode = freezed,
    Object? createKnownIds = freezed,
    Object? createAsNewVersion = null,
    Object? numeroLocal = freezed,
    Object? urgenceRef = freezed,
    Object? validationPending = null,
  }) {
    return _then(_VisiteDraft(
      localId: null == localId
          ? _self.localId
          : localId // ignore: cast_nullable_to_non_nullable
              as String,
      context: null == context
          ? _self.context
          : context // ignore: cast_nullable_to_non_nullable
              as VisiteContext,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      numeroVisite: null == numeroVisite
          ? _self.numeroVisite
          : numeroVisite // ignore: cast_nullable_to_non_nullable
              as int,
      header: null == header
          ? _self.header
          : header // ignore: cast_nullable_to_non_nullable
              as VisiteHeader,
      presences: null == presences
          ? _self._presences
          : presences // ignore: cast_nullable_to_non_nullable
              as List<VisitePresence>,
      blocs: null == blocs
          ? _self._blocs
          : blocs // ignore: cast_nullable_to_non_nullable
              as List<VisiteBloc>,
      checklist: null == checklist
          ? _self._checklist
          : checklist // ignore: cast_nullable_to_non_nullable
              as List<ChecklistAnswer>,
      photo1: null == photo1
          ? _self.photo1
          : photo1 // ignore: cast_nullable_to_non_nullable
              as VisitePhoto,
      photo2: null == photo2
          ? _self.photo2
          : photo2 // ignore: cast_nullable_to_non_nullable
              as VisitePhoto,
      serverId: freezed == serverId
          ? _self.serverId
          : serverId // ignore: cast_nullable_to_non_nullable
              as int?,
      encryptId: freezed == encryptId
          ? _self.encryptId
          : encryptId // ignore: cast_nullable_to_non_nullable
              as String?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as VisiteStatus,
      syncState: null == syncState
          ? _self.syncState
          : syncState // ignore: cast_nullable_to_non_nullable
              as VisiteSyncState,
      syncError: freezed == syncError
          ? _self.syncError
          : syncError // ignore: cast_nullable_to_non_nullable
              as String?,
      lastSyncedAt: freezed == lastSyncedAt
          ? _self.lastSyncedAt
          : lastSyncedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      dateValidationIngenieur: freezed == dateValidationIngenieur
          ? _self.dateValidationIngenieur
          : dateValidationIngenieur // ignore: cast_nullable_to_non_nullable
              as String?,
      validationIngenieurName: freezed == validationIngenieurName
          ? _self.validationIngenieurName
          : validationIngenieurName // ignore: cast_nullable_to_non_nullable
              as String?,
      dateReponseDirecteur: freezed == dateReponseDirecteur
          ? _self.dateReponseDirecteur
          : dateReponseDirecteur // ignore: cast_nullable_to_non_nullable
              as String?,
      validationDirecteurName: freezed == validationDirecteurName
          ? _self.validationDirecteurName
          : validationDirecteurName // ignore: cast_nullable_to_non_nullable
              as String?,
      commentairesDirecteur: freezed == commentairesDirecteur
          ? _self.commentairesDirecteur
          : commentairesDirecteur // ignore: cast_nullable_to_non_nullable
              as String?,
      checklistDirecteur: null == checklistDirecteur
          ? _self._checklistDirecteur
          : checklistDirecteur // ignore: cast_nullable_to_non_nullable
              as List<ChecklistAnswer>,
      recevabiliteCode: freezed == recevabiliteCode
          ? _self.recevabiliteCode
          : recevabiliteCode // ignore: cast_nullable_to_non_nullable
              as String?,
      createKnownIds: freezed == createKnownIds
          ? _self._createKnownIds
          : createKnownIds // ignore: cast_nullable_to_non_nullable
              as List<int>?,
      createAsNewVersion: null == createAsNewVersion
          ? _self.createAsNewVersion
          : createAsNewVersion // ignore: cast_nullable_to_non_nullable
              as bool,
      numeroLocal: freezed == numeroLocal
          ? _self.numeroLocal
          : numeroLocal // ignore: cast_nullable_to_non_nullable
              as String?,
      urgenceRef: freezed == urgenceRef
          ? _self.urgenceRef
          : urgenceRef // ignore: cast_nullable_to_non_nullable
              as String?,
      validationPending: null == validationPending
          ? _self.validationPending
          : validationPending // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }

  /// Create a copy of VisiteDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $VisiteContextCopyWith<$Res> get context {
    return $VisiteContextCopyWith<$Res>(_self.context, (value) {
      return _then(_self.copyWith(context: value));
    });
  }

  /// Create a copy of VisiteDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $VisiteHeaderCopyWith<$Res> get header {
    return $VisiteHeaderCopyWith<$Res>(_self.header, (value) {
      return _then(_self.copyWith(header: value));
    });
  }

  /// Create a copy of VisiteDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $VisitePhotoCopyWith<$Res> get photo1 {
    return $VisitePhotoCopyWith<$Res>(_self.photo1, (value) {
      return _then(_self.copyWith(photo1: value));
    });
  }

  /// Create a copy of VisiteDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $VisitePhotoCopyWith<$Res> get photo2 {
    return $VisitePhotoCopyWith<$Res>(_self.photo2, (value) {
      return _then(_self.copyWith(photo2: value));
    });
  }
}

/// @nodoc
mixin _$VisiteSummary {
  int get id;
  String get encryptId;
  String get affaireCode;
  String get siteCode;
  VisiteStatus get status;
  int get numeroVisite;
  String? get affaireTitle;
  String? get clientName;
  String? get structureName;
  String? get dateCreation;
  String? get dateDebut;
  String? get dateFin;
  String? get recevabilite;

  /// Create a copy of VisiteSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VisiteSummaryCopyWith<VisiteSummary> get copyWith =>
      _$VisiteSummaryCopyWithImpl<VisiteSummary>(
          this as VisiteSummary, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VisiteSummary &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.encryptId, encryptId) ||
                other.encryptId == encryptId) &&
            (identical(other.affaireCode, affaireCode) ||
                other.affaireCode == affaireCode) &&
            (identical(other.siteCode, siteCode) ||
                other.siteCode == siteCode) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.numeroVisite, numeroVisite) ||
                other.numeroVisite == numeroVisite) &&
            (identical(other.affaireTitle, affaireTitle) ||
                other.affaireTitle == affaireTitle) &&
            (identical(other.clientName, clientName) ||
                other.clientName == clientName) &&
            (identical(other.structureName, structureName) ||
                other.structureName == structureName) &&
            (identical(other.dateCreation, dateCreation) ||
                other.dateCreation == dateCreation) &&
            (identical(other.dateDebut, dateDebut) ||
                other.dateDebut == dateDebut) &&
            (identical(other.dateFin, dateFin) || other.dateFin == dateFin) &&
            (identical(other.recevabilite, recevabilite) ||
                other.recevabilite == recevabilite));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      encryptId,
      affaireCode,
      siteCode,
      status,
      numeroVisite,
      affaireTitle,
      clientName,
      structureName,
      dateCreation,
      dateDebut,
      dateFin,
      recevabilite);

  @override
  String toString() {
    return 'VisiteSummary(id: $id, encryptId: $encryptId, affaireCode: $affaireCode, siteCode: $siteCode, status: $status, numeroVisite: $numeroVisite, affaireTitle: $affaireTitle, clientName: $clientName, structureName: $structureName, dateCreation: $dateCreation, dateDebut: $dateDebut, dateFin: $dateFin, recevabilite: $recevabilite)';
  }
}

/// @nodoc
abstract mixin class $VisiteSummaryCopyWith<$Res> {
  factory $VisiteSummaryCopyWith(
          VisiteSummary value, $Res Function(VisiteSummary) _then) =
      _$VisiteSummaryCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      String encryptId,
      String affaireCode,
      String siteCode,
      VisiteStatus status,
      int numeroVisite,
      String? affaireTitle,
      String? clientName,
      String? structureName,
      String? dateCreation,
      String? dateDebut,
      String? dateFin,
      String? recevabilite});
}

/// @nodoc
class _$VisiteSummaryCopyWithImpl<$Res>
    implements $VisiteSummaryCopyWith<$Res> {
  _$VisiteSummaryCopyWithImpl(this._self, this._then);

  final VisiteSummary _self;
  final $Res Function(VisiteSummary) _then;

  /// Create a copy of VisiteSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? encryptId = null,
    Object? affaireCode = null,
    Object? siteCode = null,
    Object? status = null,
    Object? numeroVisite = null,
    Object? affaireTitle = freezed,
    Object? clientName = freezed,
    Object? structureName = freezed,
    Object? dateCreation = freezed,
    Object? dateDebut = freezed,
    Object? dateFin = freezed,
    Object? recevabilite = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      encryptId: null == encryptId
          ? _self.encryptId
          : encryptId // ignore: cast_nullable_to_non_nullable
              as String,
      affaireCode: null == affaireCode
          ? _self.affaireCode
          : affaireCode // ignore: cast_nullable_to_non_nullable
              as String,
      siteCode: null == siteCode
          ? _self.siteCode
          : siteCode // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as VisiteStatus,
      numeroVisite: null == numeroVisite
          ? _self.numeroVisite
          : numeroVisite // ignore: cast_nullable_to_non_nullable
              as int,
      affaireTitle: freezed == affaireTitle
          ? _self.affaireTitle
          : affaireTitle // ignore: cast_nullable_to_non_nullable
              as String?,
      clientName: freezed == clientName
          ? _self.clientName
          : clientName // ignore: cast_nullable_to_non_nullable
              as String?,
      structureName: freezed == structureName
          ? _self.structureName
          : structureName // ignore: cast_nullable_to_non_nullable
              as String?,
      dateCreation: freezed == dateCreation
          ? _self.dateCreation
          : dateCreation // ignore: cast_nullable_to_non_nullable
              as String?,
      dateDebut: freezed == dateDebut
          ? _self.dateDebut
          : dateDebut // ignore: cast_nullable_to_non_nullable
              as String?,
      dateFin: freezed == dateFin
          ? _self.dateFin
          : dateFin // ignore: cast_nullable_to_non_nullable
              as String?,
      recevabilite: freezed == recevabilite
          ? _self.recevabilite
          : recevabilite // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [VisiteSummary].
extension VisiteSummaryPatterns on VisiteSummary {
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
    TResult Function(_VisiteSummary value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VisiteSummary() when $default != null:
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
    TResult Function(_VisiteSummary value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisiteSummary():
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
    TResult? Function(_VisiteSummary value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisiteSummary() when $default != null:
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
            int id,
            String encryptId,
            String affaireCode,
            String siteCode,
            VisiteStatus status,
            int numeroVisite,
            String? affaireTitle,
            String? clientName,
            String? structureName,
            String? dateCreation,
            String? dateDebut,
            String? dateFin,
            String? recevabilite)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VisiteSummary() when $default != null:
        return $default(
            _that.id,
            _that.encryptId,
            _that.affaireCode,
            _that.siteCode,
            _that.status,
            _that.numeroVisite,
            _that.affaireTitle,
            _that.clientName,
            _that.structureName,
            _that.dateCreation,
            _that.dateDebut,
            _that.dateFin,
            _that.recevabilite);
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
            int id,
            String encryptId,
            String affaireCode,
            String siteCode,
            VisiteStatus status,
            int numeroVisite,
            String? affaireTitle,
            String? clientName,
            String? structureName,
            String? dateCreation,
            String? dateDebut,
            String? dateFin,
            String? recevabilite)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisiteSummary():
        return $default(
            _that.id,
            _that.encryptId,
            _that.affaireCode,
            _that.siteCode,
            _that.status,
            _that.numeroVisite,
            _that.affaireTitle,
            _that.clientName,
            _that.structureName,
            _that.dateCreation,
            _that.dateDebut,
            _that.dateFin,
            _that.recevabilite);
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
            int id,
            String encryptId,
            String affaireCode,
            String siteCode,
            VisiteStatus status,
            int numeroVisite,
            String? affaireTitle,
            String? clientName,
            String? structureName,
            String? dateCreation,
            String? dateDebut,
            String? dateFin,
            String? recevabilite)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisiteSummary() when $default != null:
        return $default(
            _that.id,
            _that.encryptId,
            _that.affaireCode,
            _that.siteCode,
            _that.status,
            _that.numeroVisite,
            _that.affaireTitle,
            _that.clientName,
            _that.structureName,
            _that.dateCreation,
            _that.dateDebut,
            _that.dateFin,
            _that.recevabilite);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _VisiteSummary implements VisiteSummary {
  const _VisiteSummary(
      {required this.id,
      required this.encryptId,
      required this.affaireCode,
      required this.siteCode,
      required this.status,
      this.numeroVisite = 1,
      this.affaireTitle,
      this.clientName,
      this.structureName,
      this.dateCreation,
      this.dateDebut,
      this.dateFin,
      this.recevabilite});

  @override
  final int id;
  @override
  final String encryptId;
  @override
  final String affaireCode;
  @override
  final String siteCode;
  @override
  final VisiteStatus status;
  @override
  @JsonKey()
  final int numeroVisite;
  @override
  final String? affaireTitle;
  @override
  final String? clientName;
  @override
  final String? structureName;
  @override
  final String? dateCreation;
  @override
  final String? dateDebut;
  @override
  final String? dateFin;
  @override
  final String? recevabilite;

  /// Create a copy of VisiteSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VisiteSummaryCopyWith<_VisiteSummary> get copyWith =>
      __$VisiteSummaryCopyWithImpl<_VisiteSummary>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VisiteSummary &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.encryptId, encryptId) ||
                other.encryptId == encryptId) &&
            (identical(other.affaireCode, affaireCode) ||
                other.affaireCode == affaireCode) &&
            (identical(other.siteCode, siteCode) ||
                other.siteCode == siteCode) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.numeroVisite, numeroVisite) ||
                other.numeroVisite == numeroVisite) &&
            (identical(other.affaireTitle, affaireTitle) ||
                other.affaireTitle == affaireTitle) &&
            (identical(other.clientName, clientName) ||
                other.clientName == clientName) &&
            (identical(other.structureName, structureName) ||
                other.structureName == structureName) &&
            (identical(other.dateCreation, dateCreation) ||
                other.dateCreation == dateCreation) &&
            (identical(other.dateDebut, dateDebut) ||
                other.dateDebut == dateDebut) &&
            (identical(other.dateFin, dateFin) || other.dateFin == dateFin) &&
            (identical(other.recevabilite, recevabilite) ||
                other.recevabilite == recevabilite));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      encryptId,
      affaireCode,
      siteCode,
      status,
      numeroVisite,
      affaireTitle,
      clientName,
      structureName,
      dateCreation,
      dateDebut,
      dateFin,
      recevabilite);

  @override
  String toString() {
    return 'VisiteSummary(id: $id, encryptId: $encryptId, affaireCode: $affaireCode, siteCode: $siteCode, status: $status, numeroVisite: $numeroVisite, affaireTitle: $affaireTitle, clientName: $clientName, structureName: $structureName, dateCreation: $dateCreation, dateDebut: $dateDebut, dateFin: $dateFin, recevabilite: $recevabilite)';
  }
}

/// @nodoc
abstract mixin class _$VisiteSummaryCopyWith<$Res>
    implements $VisiteSummaryCopyWith<$Res> {
  factory _$VisiteSummaryCopyWith(
          _VisiteSummary value, $Res Function(_VisiteSummary) _then) =
      __$VisiteSummaryCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      String encryptId,
      String affaireCode,
      String siteCode,
      VisiteStatus status,
      int numeroVisite,
      String? affaireTitle,
      String? clientName,
      String? structureName,
      String? dateCreation,
      String? dateDebut,
      String? dateFin,
      String? recevabilite});
}

/// @nodoc
class __$VisiteSummaryCopyWithImpl<$Res>
    implements _$VisiteSummaryCopyWith<$Res> {
  __$VisiteSummaryCopyWithImpl(this._self, this._then);

  final _VisiteSummary _self;
  final $Res Function(_VisiteSummary) _then;

  /// Create a copy of VisiteSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? encryptId = null,
    Object? affaireCode = null,
    Object? siteCode = null,
    Object? status = null,
    Object? numeroVisite = null,
    Object? affaireTitle = freezed,
    Object? clientName = freezed,
    Object? structureName = freezed,
    Object? dateCreation = freezed,
    Object? dateDebut = freezed,
    Object? dateFin = freezed,
    Object? recevabilite = freezed,
  }) {
    return _then(_VisiteSummary(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      encryptId: null == encryptId
          ? _self.encryptId
          : encryptId // ignore: cast_nullable_to_non_nullable
              as String,
      affaireCode: null == affaireCode
          ? _self.affaireCode
          : affaireCode // ignore: cast_nullable_to_non_nullable
              as String,
      siteCode: null == siteCode
          ? _self.siteCode
          : siteCode // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as VisiteStatus,
      numeroVisite: null == numeroVisite
          ? _self.numeroVisite
          : numeroVisite // ignore: cast_nullable_to_non_nullable
              as int,
      affaireTitle: freezed == affaireTitle
          ? _self.affaireTitle
          : affaireTitle // ignore: cast_nullable_to_non_nullable
              as String?,
      clientName: freezed == clientName
          ? _self.clientName
          : clientName // ignore: cast_nullable_to_non_nullable
              as String?,
      structureName: freezed == structureName
          ? _self.structureName
          : structureName // ignore: cast_nullable_to_non_nullable
              as String?,
      dateCreation: freezed == dateCreation
          ? _self.dateCreation
          : dateCreation // ignore: cast_nullable_to_non_nullable
              as String?,
      dateDebut: freezed == dateDebut
          ? _self.dateDebut
          : dateDebut // ignore: cast_nullable_to_non_nullable
              as String?,
      dateFin: freezed == dateFin
          ? _self.dateFin
          : dateFin // ignore: cast_nullable_to_non_nullable
              as String?,
      recevabilite: freezed == recevabilite
          ? _self.recevabilite
          : recevabilite // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$VisitePage {
  List<VisiteSummary> get items;
  int get page;
  int get lastPage;
  int get total;

  /// Create a copy of VisitePage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VisitePageCopyWith<VisitePage> get copyWith =>
      _$VisitePageCopyWithImpl<VisitePage>(this as VisitePage, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VisitePage &&
            const DeepCollectionEquality().equals(other.items, items) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.lastPage, lastPage) ||
                other.lastPage == lastPage) &&
            (identical(other.total, total) || other.total == total));
  }

  @override
  int get hashCode => Object.hash(runtimeType,
      const DeepCollectionEquality().hash(items), page, lastPage, total);

  @override
  String toString() {
    return 'VisitePage(items: $items, page: $page, lastPage: $lastPage, total: $total)';
  }
}

/// @nodoc
abstract mixin class $VisitePageCopyWith<$Res> {
  factory $VisitePageCopyWith(
          VisitePage value, $Res Function(VisitePage) _then) =
      _$VisitePageCopyWithImpl;
  @useResult
  $Res call({List<VisiteSummary> items, int page, int lastPage, int total});
}

/// @nodoc
class _$VisitePageCopyWithImpl<$Res> implements $VisitePageCopyWith<$Res> {
  _$VisitePageCopyWithImpl(this._self, this._then);

  final VisitePage _self;
  final $Res Function(VisitePage) _then;

  /// Create a copy of VisitePage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? page = null,
    Object? lastPage = null,
    Object? total = null,
  }) {
    return _then(_self.copyWith(
      items: null == items
          ? _self.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<VisiteSummary>,
      page: null == page
          ? _self.page
          : page // ignore: cast_nullable_to_non_nullable
              as int,
      lastPage: null == lastPage
          ? _self.lastPage
          : lastPage // ignore: cast_nullable_to_non_nullable
              as int,
      total: null == total
          ? _self.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// Adds pattern-matching-related methods to [VisitePage].
extension VisitePagePatterns on VisitePage {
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
    TResult Function(_VisitePage value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VisitePage() when $default != null:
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
    TResult Function(_VisitePage value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisitePage():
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
    TResult? Function(_VisitePage value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisitePage() when $default != null:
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
            List<VisiteSummary> items, int page, int lastPage, int total)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VisitePage() when $default != null:
        return $default(_that.items, _that.page, _that.lastPage, _that.total);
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
            List<VisiteSummary> items, int page, int lastPage, int total)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisitePage():
        return $default(_that.items, _that.page, _that.lastPage, _that.total);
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
            List<VisiteSummary> items, int page, int lastPage, int total)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisitePage() when $default != null:
        return $default(_that.items, _that.page, _that.lastPage, _that.total);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _VisitePage implements VisitePage {
  const _VisitePage(
      {required final List<VisiteSummary> items,
      required this.page,
      required this.lastPage,
      required this.total})
      : _items = items;

  final List<VisiteSummary> _items;
  @override
  List<VisiteSummary> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  final int page;
  @override
  final int lastPage;
  @override
  final int total;

  /// Create a copy of VisitePage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VisitePageCopyWith<_VisitePage> get copyWith =>
      __$VisitePageCopyWithImpl<_VisitePage>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VisitePage &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.lastPage, lastPage) ||
                other.lastPage == lastPage) &&
            (identical(other.total, total) || other.total == total));
  }

  @override
  int get hashCode => Object.hash(runtimeType,
      const DeepCollectionEquality().hash(_items), page, lastPage, total);

  @override
  String toString() {
    return 'VisitePage(items: $items, page: $page, lastPage: $lastPage, total: $total)';
  }
}

/// @nodoc
abstract mixin class _$VisitePageCopyWith<$Res>
    implements $VisitePageCopyWith<$Res> {
  factory _$VisitePageCopyWith(
          _VisitePage value, $Res Function(_VisitePage) _then) =
      __$VisitePageCopyWithImpl;
  @override
  @useResult
  $Res call({List<VisiteSummary> items, int page, int lastPage, int total});
}

/// @nodoc
class __$VisitePageCopyWithImpl<$Res> implements _$VisitePageCopyWith<$Res> {
  __$VisitePageCopyWithImpl(this._self, this._then);

  final _VisitePage _self;
  final $Res Function(_VisitePage) _then;

  /// Create a copy of VisitePage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? items = null,
    Object? page = null,
    Object? lastPage = null,
    Object? total = null,
  }) {
    return _then(_VisitePage(
      items: null == items
          ? _self._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<VisiteSummary>,
      page: null == page
          ? _self.page
          : page // ignore: cast_nullable_to_non_nullable
              as int,
      lastPage: null == lastPage
          ? _self.lastPage
          : lastPage // ignore: cast_nullable_to_non_nullable
              as int,
      total: null == total
          ? _self.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
mixin _$VisiteExistence {
  bool get exists;
  String? get avisCentral;
  String get lastChangement;

  /// Create a copy of VisiteExistence
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VisiteExistenceCopyWith<VisiteExistence> get copyWith =>
      _$VisiteExistenceCopyWithImpl<VisiteExistence>(
          this as VisiteExistence, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VisiteExistence &&
            (identical(other.exists, exists) || other.exists == exists) &&
            (identical(other.avisCentral, avisCentral) ||
                other.avisCentral == avisCentral) &&
            (identical(other.lastChangement, lastChangement) ||
                other.lastChangement == lastChangement));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, exists, avisCentral, lastChangement);

  @override
  String toString() {
    return 'VisiteExistence(exists: $exists, avisCentral: $avisCentral, lastChangement: $lastChangement)';
  }
}

/// @nodoc
abstract mixin class $VisiteExistenceCopyWith<$Res> {
  factory $VisiteExistenceCopyWith(
          VisiteExistence value, $Res Function(VisiteExistence) _then) =
      _$VisiteExistenceCopyWithImpl;
  @useResult
  $Res call({bool exists, String? avisCentral, String lastChangement});
}

/// @nodoc
class _$VisiteExistenceCopyWithImpl<$Res>
    implements $VisiteExistenceCopyWith<$Res> {
  _$VisiteExistenceCopyWithImpl(this._self, this._then);

  final VisiteExistence _self;
  final $Res Function(VisiteExistence) _then;

  /// Create a copy of VisiteExistence
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? exists = null,
    Object? avisCentral = freezed,
    Object? lastChangement = null,
  }) {
    return _then(_self.copyWith(
      exists: null == exists
          ? _self.exists
          : exists // ignore: cast_nullable_to_non_nullable
              as bool,
      avisCentral: freezed == avisCentral
          ? _self.avisCentral
          : avisCentral // ignore: cast_nullable_to_non_nullable
              as String?,
      lastChangement: null == lastChangement
          ? _self.lastChangement
          : lastChangement // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [VisiteExistence].
extension VisiteExistencePatterns on VisiteExistence {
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
    TResult Function(_VisiteExistence value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VisiteExistence() when $default != null:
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
    TResult Function(_VisiteExistence value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisiteExistence():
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
    TResult? Function(_VisiteExistence value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisiteExistence() when $default != null:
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
    TResult Function(bool exists, String? avisCentral, String lastChangement)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VisiteExistence() when $default != null:
        return $default(_that.exists, _that.avisCentral, _that.lastChangement);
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
    TResult Function(bool exists, String? avisCentral, String lastChangement)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisiteExistence():
        return $default(_that.exists, _that.avisCentral, _that.lastChangement);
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
    TResult? Function(bool exists, String? avisCentral, String lastChangement)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisiteExistence() when $default != null:
        return $default(_that.exists, _that.avisCentral, _that.lastChangement);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _VisiteExistence implements VisiteExistence {
  const _VisiteExistence(
      {required this.exists, this.avisCentral, this.lastChangement = 'ATT'});

  @override
  final bool exists;
  @override
  final String? avisCentral;
  @override
  @JsonKey()
  final String lastChangement;

  /// Create a copy of VisiteExistence
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VisiteExistenceCopyWith<_VisiteExistence> get copyWith =>
      __$VisiteExistenceCopyWithImpl<_VisiteExistence>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VisiteExistence &&
            (identical(other.exists, exists) || other.exists == exists) &&
            (identical(other.avisCentral, avisCentral) ||
                other.avisCentral == avisCentral) &&
            (identical(other.lastChangement, lastChangement) ||
                other.lastChangement == lastChangement));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, exists, avisCentral, lastChangement);

  @override
  String toString() {
    return 'VisiteExistence(exists: $exists, avisCentral: $avisCentral, lastChangement: $lastChangement)';
  }
}

/// @nodoc
abstract mixin class _$VisiteExistenceCopyWith<$Res>
    implements $VisiteExistenceCopyWith<$Res> {
  factory _$VisiteExistenceCopyWith(
          _VisiteExistence value, $Res Function(_VisiteExistence) _then) =
      __$VisiteExistenceCopyWithImpl;
  @override
  @useResult
  $Res call({bool exists, String? avisCentral, String lastChangement});
}

/// @nodoc
class __$VisiteExistenceCopyWithImpl<$Res>
    implements _$VisiteExistenceCopyWith<$Res> {
  __$VisiteExistenceCopyWithImpl(this._self, this._then);

  final _VisiteExistence _self;
  final $Res Function(_VisiteExistence) _then;

  /// Create a copy of VisiteExistence
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? exists = null,
    Object? avisCentral = freezed,
    Object? lastChangement = null,
  }) {
    return _then(_VisiteExistence(
      exists: null == exists
          ? _self.exists
          : exists // ignore: cast_nullable_to_non_nullable
              as bool,
      avisCentral: freezed == avisCentral
          ? _self.avisCentral
          : avisCentral // ignore: cast_nullable_to_non_nullable
              as String?,
      lastChangement: null == lastChangement
          ? _self.lastChangement
          : lastChangement // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
mixin _$VisitePrefill {
  List<VisiteBloc> get blocs;
  String? get clientName;
  String? get operationTitle;
  String? get refBrd;
  String? get distance;
  String? get localisation;
  String? get latitude;
  String? get longitude;

  /// Create a copy of VisitePrefill
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VisitePrefillCopyWith<VisitePrefill> get copyWith =>
      _$VisitePrefillCopyWithImpl<VisitePrefill>(
          this as VisitePrefill, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VisitePrefill &&
            const DeepCollectionEquality().equals(other.blocs, blocs) &&
            (identical(other.clientName, clientName) ||
                other.clientName == clientName) &&
            (identical(other.operationTitle, operationTitle) ||
                other.operationTitle == operationTitle) &&
            (identical(other.refBrd, refBrd) || other.refBrd == refBrd) &&
            (identical(other.distance, distance) ||
                other.distance == distance) &&
            (identical(other.localisation, localisation) ||
                other.localisation == localisation) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(blocs),
      clientName,
      operationTitle,
      refBrd,
      distance,
      localisation,
      latitude,
      longitude);

  @override
  String toString() {
    return 'VisitePrefill(blocs: $blocs, clientName: $clientName, operationTitle: $operationTitle, refBrd: $refBrd, distance: $distance, localisation: $localisation, latitude: $latitude, longitude: $longitude)';
  }
}

/// @nodoc
abstract mixin class $VisitePrefillCopyWith<$Res> {
  factory $VisitePrefillCopyWith(
          VisitePrefill value, $Res Function(VisitePrefill) _then) =
      _$VisitePrefillCopyWithImpl;
  @useResult
  $Res call(
      {List<VisiteBloc> blocs,
      String? clientName,
      String? operationTitle,
      String? refBrd,
      String? distance,
      String? localisation,
      String? latitude,
      String? longitude});
}

/// @nodoc
class _$VisitePrefillCopyWithImpl<$Res>
    implements $VisitePrefillCopyWith<$Res> {
  _$VisitePrefillCopyWithImpl(this._self, this._then);

  final VisitePrefill _self;
  final $Res Function(VisitePrefill) _then;

  /// Create a copy of VisitePrefill
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? blocs = null,
    Object? clientName = freezed,
    Object? operationTitle = freezed,
    Object? refBrd = freezed,
    Object? distance = freezed,
    Object? localisation = freezed,
    Object? latitude = freezed,
    Object? longitude = freezed,
  }) {
    return _then(_self.copyWith(
      blocs: null == blocs
          ? _self.blocs
          : blocs // ignore: cast_nullable_to_non_nullable
              as List<VisiteBloc>,
      clientName: freezed == clientName
          ? _self.clientName
          : clientName // ignore: cast_nullable_to_non_nullable
              as String?,
      operationTitle: freezed == operationTitle
          ? _self.operationTitle
          : operationTitle // ignore: cast_nullable_to_non_nullable
              as String?,
      refBrd: freezed == refBrd
          ? _self.refBrd
          : refBrd // ignore: cast_nullable_to_non_nullable
              as String?,
      distance: freezed == distance
          ? _self.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as String?,
      localisation: freezed == localisation
          ? _self.localisation
          : localisation // ignore: cast_nullable_to_non_nullable
              as String?,
      latitude: freezed == latitude
          ? _self.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as String?,
      longitude: freezed == longitude
          ? _self.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [VisitePrefill].
extension VisitePrefillPatterns on VisitePrefill {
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
    TResult Function(_VisitePrefill value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VisitePrefill() when $default != null:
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
    TResult Function(_VisitePrefill value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisitePrefill():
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
    TResult? Function(_VisitePrefill value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisitePrefill() when $default != null:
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
            List<VisiteBloc> blocs,
            String? clientName,
            String? operationTitle,
            String? refBrd,
            String? distance,
            String? localisation,
            String? latitude,
            String? longitude)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VisitePrefill() when $default != null:
        return $default(
            _that.blocs,
            _that.clientName,
            _that.operationTitle,
            _that.refBrd,
            _that.distance,
            _that.localisation,
            _that.latitude,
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
    TResult Function(
            List<VisiteBloc> blocs,
            String? clientName,
            String? operationTitle,
            String? refBrd,
            String? distance,
            String? localisation,
            String? latitude,
            String? longitude)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisitePrefill():
        return $default(
            _that.blocs,
            _that.clientName,
            _that.operationTitle,
            _that.refBrd,
            _that.distance,
            _that.localisation,
            _that.latitude,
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
    TResult? Function(
            List<VisiteBloc> blocs,
            String? clientName,
            String? operationTitle,
            String? refBrd,
            String? distance,
            String? localisation,
            String? latitude,
            String? longitude)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VisitePrefill() when $default != null:
        return $default(
            _that.blocs,
            _that.clientName,
            _that.operationTitle,
            _that.refBrd,
            _that.distance,
            _that.localisation,
            _that.latitude,
            _that.longitude);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _VisitePrefill implements VisitePrefill {
  const _VisitePrefill(
      {final List<VisiteBloc> blocs = const <VisiteBloc>[],
      this.clientName,
      this.operationTitle,
      this.refBrd,
      this.distance,
      this.localisation,
      this.latitude,
      this.longitude})
      : _blocs = blocs;

  final List<VisiteBloc> _blocs;
  @override
  @JsonKey()
  List<VisiteBloc> get blocs {
    if (_blocs is EqualUnmodifiableListView) return _blocs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_blocs);
  }

  @override
  final String? clientName;
  @override
  final String? operationTitle;
  @override
  final String? refBrd;
  @override
  final String? distance;
  @override
  final String? localisation;
  @override
  final String? latitude;
  @override
  final String? longitude;

  /// Create a copy of VisitePrefill
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VisitePrefillCopyWith<_VisitePrefill> get copyWith =>
      __$VisitePrefillCopyWithImpl<_VisitePrefill>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VisitePrefill &&
            const DeepCollectionEquality().equals(other._blocs, _blocs) &&
            (identical(other.clientName, clientName) ||
                other.clientName == clientName) &&
            (identical(other.operationTitle, operationTitle) ||
                other.operationTitle == operationTitle) &&
            (identical(other.refBrd, refBrd) || other.refBrd == refBrd) &&
            (identical(other.distance, distance) ||
                other.distance == distance) &&
            (identical(other.localisation, localisation) ||
                other.localisation == localisation) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_blocs),
      clientName,
      operationTitle,
      refBrd,
      distance,
      localisation,
      latitude,
      longitude);

  @override
  String toString() {
    return 'VisitePrefill(blocs: $blocs, clientName: $clientName, operationTitle: $operationTitle, refBrd: $refBrd, distance: $distance, localisation: $localisation, latitude: $latitude, longitude: $longitude)';
  }
}

/// @nodoc
abstract mixin class _$VisitePrefillCopyWith<$Res>
    implements $VisitePrefillCopyWith<$Res> {
  factory _$VisitePrefillCopyWith(
          _VisitePrefill value, $Res Function(_VisitePrefill) _then) =
      __$VisitePrefillCopyWithImpl;
  @override
  @useResult
  $Res call(
      {List<VisiteBloc> blocs,
      String? clientName,
      String? operationTitle,
      String? refBrd,
      String? distance,
      String? localisation,
      String? latitude,
      String? longitude});
}

/// @nodoc
class __$VisitePrefillCopyWithImpl<$Res>
    implements _$VisitePrefillCopyWith<$Res> {
  __$VisitePrefillCopyWithImpl(this._self, this._then);

  final _VisitePrefill _self;
  final $Res Function(_VisitePrefill) _then;

  /// Create a copy of VisitePrefill
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? blocs = null,
    Object? clientName = freezed,
    Object? operationTitle = freezed,
    Object? refBrd = freezed,
    Object? distance = freezed,
    Object? localisation = freezed,
    Object? latitude = freezed,
    Object? longitude = freezed,
  }) {
    return _then(_VisitePrefill(
      blocs: null == blocs
          ? _self._blocs
          : blocs // ignore: cast_nullable_to_non_nullable
              as List<VisiteBloc>,
      clientName: freezed == clientName
          ? _self.clientName
          : clientName // ignore: cast_nullable_to_non_nullable
              as String?,
      operationTitle: freezed == operationTitle
          ? _self.operationTitle
          : operationTitle // ignore: cast_nullable_to_non_nullable
              as String?,
      refBrd: freezed == refBrd
          ? _self.refBrd
          : refBrd // ignore: cast_nullable_to_non_nullable
              as String?,
      distance: freezed == distance
          ? _self.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as String?,
      localisation: freezed == localisation
          ? _self.localisation
          : localisation // ignore: cast_nullable_to_non_nullable
              as String?,
      latitude: freezed == latitude
          ? _self.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as String?,
      longitude: freezed == longitude
          ? _self.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
