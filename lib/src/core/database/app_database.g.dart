// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $LocalUsersTable extends LocalUsers
    with TableInfo<$LocalUsersTable, LocalUser> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalUsersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _matriculeMeta =
      const VerificationMeta('matricule');
  @override
  late final GeneratedColumn<String> matricule = GeneratedColumn<String>(
      'matricule', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _profileJsonMeta =
      const VerificationMeta('profileJson');
  @override
  late final GeneratedColumn<String> profileJson = GeneratedColumn<String>(
      'profile_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _lastOnlineLoginMeta =
      const VerificationMeta('lastOnlineLogin');
  @override
  late final GeneratedColumn<DateTime> lastOnlineLogin =
      GeneratedColumn<DateTime>('last_online_login', aliasedName, false,
          type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [matricule, profileJson, lastOnlineLogin];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_users';
  @override
  VerificationContext validateIntegrity(Insertable<LocalUser> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('matricule')) {
      context.handle(_matriculeMeta,
          matricule.isAcceptableOrUnknown(data['matricule']!, _matriculeMeta));
    } else if (isInserting) {
      context.missing(_matriculeMeta);
    }
    if (data.containsKey('profile_json')) {
      context.handle(
          _profileJsonMeta,
          profileJson.isAcceptableOrUnknown(
              data['profile_json']!, _profileJsonMeta));
    } else if (isInserting) {
      context.missing(_profileJsonMeta);
    }
    if (data.containsKey('last_online_login')) {
      context.handle(
          _lastOnlineLoginMeta,
          lastOnlineLogin.isAcceptableOrUnknown(
              data['last_online_login']!, _lastOnlineLoginMeta));
    } else if (isInserting) {
      context.missing(_lastOnlineLoginMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {matricule};
  @override
  LocalUser map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalUser(
      matricule: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}matricule'])!,
      profileJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}profile_json'])!,
      lastOnlineLogin: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_online_login'])!,
    );
  }

  @override
  $LocalUsersTable createAlias(String alias) {
    return $LocalUsersTable(attachedDatabase, alias);
  }
}

class LocalUser extends DataClass implements Insertable<LocalUser> {
  final String matricule;
  final String profileJson;
  final DateTime lastOnlineLogin;
  const LocalUser(
      {required this.matricule,
      required this.profileJson,
      required this.lastOnlineLogin});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['matricule'] = Variable<String>(matricule);
    map['profile_json'] = Variable<String>(profileJson);
    map['last_online_login'] = Variable<DateTime>(lastOnlineLogin);
    return map;
  }

  LocalUsersCompanion toCompanion(bool nullToAbsent) {
    return LocalUsersCompanion(
      matricule: Value(matricule),
      profileJson: Value(profileJson),
      lastOnlineLogin: Value(lastOnlineLogin),
    );
  }

  factory LocalUser.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalUser(
      matricule: serializer.fromJson<String>(json['matricule']),
      profileJson: serializer.fromJson<String>(json['profileJson']),
      lastOnlineLogin: serializer.fromJson<DateTime>(json['lastOnlineLogin']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'matricule': serializer.toJson<String>(matricule),
      'profileJson': serializer.toJson<String>(profileJson),
      'lastOnlineLogin': serializer.toJson<DateTime>(lastOnlineLogin),
    };
  }

  LocalUser copyWith(
          {String? matricule,
          String? profileJson,
          DateTime? lastOnlineLogin}) =>
      LocalUser(
        matricule: matricule ?? this.matricule,
        profileJson: profileJson ?? this.profileJson,
        lastOnlineLogin: lastOnlineLogin ?? this.lastOnlineLogin,
      );
  LocalUser copyWithCompanion(LocalUsersCompanion data) {
    return LocalUser(
      matricule: data.matricule.present ? data.matricule.value : this.matricule,
      profileJson:
          data.profileJson.present ? data.profileJson.value : this.profileJson,
      lastOnlineLogin: data.lastOnlineLogin.present
          ? data.lastOnlineLogin.value
          : this.lastOnlineLogin,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalUser(')
          ..write('matricule: $matricule, ')
          ..write('profileJson: $profileJson, ')
          ..write('lastOnlineLogin: $lastOnlineLogin')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(matricule, profileJson, lastOnlineLogin);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalUser &&
          other.matricule == this.matricule &&
          other.profileJson == this.profileJson &&
          other.lastOnlineLogin == this.lastOnlineLogin);
}

class LocalUsersCompanion extends UpdateCompanion<LocalUser> {
  final Value<String> matricule;
  final Value<String> profileJson;
  final Value<DateTime> lastOnlineLogin;
  final Value<int> rowid;
  const LocalUsersCompanion({
    this.matricule = const Value.absent(),
    this.profileJson = const Value.absent(),
    this.lastOnlineLogin = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalUsersCompanion.insert({
    required String matricule,
    required String profileJson,
    required DateTime lastOnlineLogin,
    this.rowid = const Value.absent(),
  })  : matricule = Value(matricule),
        profileJson = Value(profileJson),
        lastOnlineLogin = Value(lastOnlineLogin);
  static Insertable<LocalUser> custom({
    Expression<String>? matricule,
    Expression<String>? profileJson,
    Expression<DateTime>? lastOnlineLogin,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (matricule != null) 'matricule': matricule,
      if (profileJson != null) 'profile_json': profileJson,
      if (lastOnlineLogin != null) 'last_online_login': lastOnlineLogin,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalUsersCompanion copyWith(
      {Value<String>? matricule,
      Value<String>? profileJson,
      Value<DateTime>? lastOnlineLogin,
      Value<int>? rowid}) {
    return LocalUsersCompanion(
      matricule: matricule ?? this.matricule,
      profileJson: profileJson ?? this.profileJson,
      lastOnlineLogin: lastOnlineLogin ?? this.lastOnlineLogin,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (matricule.present) {
      map['matricule'] = Variable<String>(matricule.value);
    }
    if (profileJson.present) {
      map['profile_json'] = Variable<String>(profileJson.value);
    }
    if (lastOnlineLogin.present) {
      map['last_online_login'] = Variable<DateTime>(lastOnlineLogin.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalUsersCompanion(')
          ..write('matricule: $matricule, ')
          ..write('profileJson: $profileJson, ')
          ..write('lastOnlineLogin: $lastOnlineLogin, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CachedAffairesTable extends CachedAffaires
    with TableInfo<$CachedAffairesTable, CachedAffaire> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedAffairesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _ownerMatriculeMeta =
      const VerificationMeta('ownerMatricule');
  @override
  late final GeneratedColumn<String> ownerMatricule = GeneratedColumn<String>(
      'owner_matricule', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
      'code', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _jsonMeta = const VerificationMeta('json');
  @override
  late final GeneratedColumn<String> json = GeneratedColumn<String>(
      'json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _syncedAtMeta =
      const VerificationMeta('syncedAt');
  @override
  late final GeneratedColumn<DateTime> syncedAt = GeneratedColumn<DateTime>(
      'synced_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [ownerMatricule, code, json, syncedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_affaires';
  @override
  VerificationContext validateIntegrity(Insertable<CachedAffaire> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('owner_matricule')) {
      context.handle(
          _ownerMatriculeMeta,
          ownerMatricule.isAcceptableOrUnknown(
              data['owner_matricule']!, _ownerMatriculeMeta));
    } else if (isInserting) {
      context.missing(_ownerMatriculeMeta);
    }
    if (data.containsKey('code')) {
      context.handle(
          _codeMeta, code.isAcceptableOrUnknown(data['code']!, _codeMeta));
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('json')) {
      context.handle(
          _jsonMeta, json.isAcceptableOrUnknown(data['json']!, _jsonMeta));
    } else if (isInserting) {
      context.missing(_jsonMeta);
    }
    if (data.containsKey('synced_at')) {
      context.handle(_syncedAtMeta,
          syncedAt.isAcceptableOrUnknown(data['synced_at']!, _syncedAtMeta));
    } else if (isInserting) {
      context.missing(_syncedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {ownerMatricule, code};
  @override
  CachedAffaire map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedAffaire(
      ownerMatricule: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}owner_matricule'])!,
      code: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}code'])!,
      json: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}json'])!,
      syncedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}synced_at'])!,
    );
  }

  @override
  $CachedAffairesTable createAlias(String alias) {
    return $CachedAffairesTable(attachedDatabase, alias);
  }
}

class CachedAffaire extends DataClass implements Insertable<CachedAffaire> {
  final String ownerMatricule;
  final String code;
  final String json;
  final DateTime syncedAt;
  const CachedAffaire(
      {required this.ownerMatricule,
      required this.code,
      required this.json,
      required this.syncedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['owner_matricule'] = Variable<String>(ownerMatricule);
    map['code'] = Variable<String>(code);
    map['json'] = Variable<String>(json);
    map['synced_at'] = Variable<DateTime>(syncedAt);
    return map;
  }

  CachedAffairesCompanion toCompanion(bool nullToAbsent) {
    return CachedAffairesCompanion(
      ownerMatricule: Value(ownerMatricule),
      code: Value(code),
      json: Value(json),
      syncedAt: Value(syncedAt),
    );
  }

  factory CachedAffaire.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedAffaire(
      ownerMatricule: serializer.fromJson<String>(json['ownerMatricule']),
      code: serializer.fromJson<String>(json['code']),
      json: serializer.fromJson<String>(json['json']),
      syncedAt: serializer.fromJson<DateTime>(json['syncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'ownerMatricule': serializer.toJson<String>(ownerMatricule),
      'code': serializer.toJson<String>(code),
      'json': serializer.toJson<String>(json),
      'syncedAt': serializer.toJson<DateTime>(syncedAt),
    };
  }

  CachedAffaire copyWith(
          {String? ownerMatricule,
          String? code,
          String? json,
          DateTime? syncedAt}) =>
      CachedAffaire(
        ownerMatricule: ownerMatricule ?? this.ownerMatricule,
        code: code ?? this.code,
        json: json ?? this.json,
        syncedAt: syncedAt ?? this.syncedAt,
      );
  CachedAffaire copyWithCompanion(CachedAffairesCompanion data) {
    return CachedAffaire(
      ownerMatricule: data.ownerMatricule.present
          ? data.ownerMatricule.value
          : this.ownerMatricule,
      code: data.code.present ? data.code.value : this.code,
      json: data.json.present ? data.json.value : this.json,
      syncedAt: data.syncedAt.present ? data.syncedAt.value : this.syncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedAffaire(')
          ..write('ownerMatricule: $ownerMatricule, ')
          ..write('code: $code, ')
          ..write('json: $json, ')
          ..write('syncedAt: $syncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(ownerMatricule, code, json, syncedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedAffaire &&
          other.ownerMatricule == this.ownerMatricule &&
          other.code == this.code &&
          other.json == this.json &&
          other.syncedAt == this.syncedAt);
}

class CachedAffairesCompanion extends UpdateCompanion<CachedAffaire> {
  final Value<String> ownerMatricule;
  final Value<String> code;
  final Value<String> json;
  final Value<DateTime> syncedAt;
  final Value<int> rowid;
  const CachedAffairesCompanion({
    this.ownerMatricule = const Value.absent(),
    this.code = const Value.absent(),
    this.json = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedAffairesCompanion.insert({
    required String ownerMatricule,
    required String code,
    required String json,
    required DateTime syncedAt,
    this.rowid = const Value.absent(),
  })  : ownerMatricule = Value(ownerMatricule),
        code = Value(code),
        json = Value(json),
        syncedAt = Value(syncedAt);
  static Insertable<CachedAffaire> custom({
    Expression<String>? ownerMatricule,
    Expression<String>? code,
    Expression<String>? json,
    Expression<DateTime>? syncedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (ownerMatricule != null) 'owner_matricule': ownerMatricule,
      if (code != null) 'code': code,
      if (json != null) 'json': json,
      if (syncedAt != null) 'synced_at': syncedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedAffairesCompanion copyWith(
      {Value<String>? ownerMatricule,
      Value<String>? code,
      Value<String>? json,
      Value<DateTime>? syncedAt,
      Value<int>? rowid}) {
    return CachedAffairesCompanion(
      ownerMatricule: ownerMatricule ?? this.ownerMatricule,
      code: code ?? this.code,
      json: json ?? this.json,
      syncedAt: syncedAt ?? this.syncedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (ownerMatricule.present) {
      map['owner_matricule'] = Variable<String>(ownerMatricule.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (json.present) {
      map['json'] = Variable<String>(json.value);
    }
    if (syncedAt.present) {
      map['synced_at'] = Variable<DateTime>(syncedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedAffairesCompanion(')
          ..write('ownerMatricule: $ownerMatricule, ')
          ..write('code: $code, ')
          ..write('json: $json, ')
          ..write('syncedAt: $syncedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalVisitesTable extends LocalVisites
    with TableInfo<$LocalVisitesTable, LocalVisite> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalVisitesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _localIdMeta =
      const VerificationMeta('localId');
  @override
  late final GeneratedColumn<String> localId = GeneratedColumn<String>(
      'local_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _ownerMatriculeMeta =
      const VerificationMeta('ownerMatricule');
  @override
  late final GeneratedColumn<String> ownerMatricule = GeneratedColumn<String>(
      'owner_matricule', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _numeroLocalMeta =
      const VerificationMeta('numeroLocal');
  @override
  late final GeneratedColumn<String> numeroLocal = GeneratedColumn<String>(
      'numero_local', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _urgenceRefMeta =
      const VerificationMeta('urgenceRef');
  @override
  late final GeneratedColumn<String> urgenceRef = GeneratedColumn<String>(
      'urgence_ref', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _serverIdMeta =
      const VerificationMeta('serverId');
  @override
  late final GeneratedColumn<int> serverId = GeneratedColumn<int>(
      'server_id', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _syncStateMeta =
      const VerificationMeta('syncState');
  @override
  late final GeneratedColumn<String> syncState = GeneratedColumn<String>(
      'sync_state', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _jsonMeta = const VerificationMeta('json');
  @override
  late final GeneratedColumn<String> json = GeneratedColumn<String>(
      'json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        localId,
        ownerMatricule,
        numeroLocal,
        urgenceRef,
        serverId,
        status,
        syncState,
        updatedAt,
        json
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_visites';
  @override
  VerificationContext validateIntegrity(Insertable<LocalVisite> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('local_id')) {
      context.handle(_localIdMeta,
          localId.isAcceptableOrUnknown(data['local_id']!, _localIdMeta));
    } else if (isInserting) {
      context.missing(_localIdMeta);
    }
    if (data.containsKey('owner_matricule')) {
      context.handle(
          _ownerMatriculeMeta,
          ownerMatricule.isAcceptableOrUnknown(
              data['owner_matricule']!, _ownerMatriculeMeta));
    } else if (isInserting) {
      context.missing(_ownerMatriculeMeta);
    }
    if (data.containsKey('numero_local')) {
      context.handle(
          _numeroLocalMeta,
          numeroLocal.isAcceptableOrUnknown(
              data['numero_local']!, _numeroLocalMeta));
    }
    if (data.containsKey('urgence_ref')) {
      context.handle(
          _urgenceRefMeta,
          urgenceRef.isAcceptableOrUnknown(
              data['urgence_ref']!, _urgenceRefMeta));
    }
    if (data.containsKey('server_id')) {
      context.handle(_serverIdMeta,
          serverId.isAcceptableOrUnknown(data['server_id']!, _serverIdMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('sync_state')) {
      context.handle(_syncStateMeta,
          syncState.isAcceptableOrUnknown(data['sync_state']!, _syncStateMeta));
    } else if (isInserting) {
      context.missing(_syncStateMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('json')) {
      context.handle(
          _jsonMeta, json.isAcceptableOrUnknown(data['json']!, _jsonMeta));
    } else if (isInserting) {
      context.missing(_jsonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {localId};
  @override
  LocalVisite map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalVisite(
      localId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}local_id'])!,
      ownerMatricule: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}owner_matricule'])!,
      numeroLocal: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}numero_local']),
      urgenceRef: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}urgence_ref']),
      serverId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}server_id']),
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      syncState: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_state'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      json: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}json'])!,
    );
  }

  @override
  $LocalVisitesTable createAlias(String alias) {
    return $LocalVisitesTable(attachedDatabase, alias);
  }
}

class LocalVisite extends DataClass implements Insertable<LocalVisite> {
  final String localId;
  final String ownerMatricule;

  /// Local number `VP-AAAA-NNNN` (unique per engineer and year).
  final String? numeroLocal;

  /// Temporary affair reference of an emergency report `URG-AAAA-NNN`.
  final String? urgenceRef;
  final int? serverId;
  final String status;
  final String syncState;
  final DateTime updatedAt;
  final String json;
  const LocalVisite(
      {required this.localId,
      required this.ownerMatricule,
      this.numeroLocal,
      this.urgenceRef,
      this.serverId,
      required this.status,
      required this.syncState,
      required this.updatedAt,
      required this.json});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['local_id'] = Variable<String>(localId);
    map['owner_matricule'] = Variable<String>(ownerMatricule);
    if (!nullToAbsent || numeroLocal != null) {
      map['numero_local'] = Variable<String>(numeroLocal);
    }
    if (!nullToAbsent || urgenceRef != null) {
      map['urgence_ref'] = Variable<String>(urgenceRef);
    }
    if (!nullToAbsent || serverId != null) {
      map['server_id'] = Variable<int>(serverId);
    }
    map['status'] = Variable<String>(status);
    map['sync_state'] = Variable<String>(syncState);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['json'] = Variable<String>(json);
    return map;
  }

  LocalVisitesCompanion toCompanion(bool nullToAbsent) {
    return LocalVisitesCompanion(
      localId: Value(localId),
      ownerMatricule: Value(ownerMatricule),
      numeroLocal: numeroLocal == null && nullToAbsent
          ? const Value.absent()
          : Value(numeroLocal),
      urgenceRef: urgenceRef == null && nullToAbsent
          ? const Value.absent()
          : Value(urgenceRef),
      serverId: serverId == null && nullToAbsent
          ? const Value.absent()
          : Value(serverId),
      status: Value(status),
      syncState: Value(syncState),
      updatedAt: Value(updatedAt),
      json: Value(json),
    );
  }

  factory LocalVisite.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalVisite(
      localId: serializer.fromJson<String>(json['localId']),
      ownerMatricule: serializer.fromJson<String>(json['ownerMatricule']),
      numeroLocal: serializer.fromJson<String?>(json['numeroLocal']),
      urgenceRef: serializer.fromJson<String?>(json['urgenceRef']),
      serverId: serializer.fromJson<int?>(json['serverId']),
      status: serializer.fromJson<String>(json['status']),
      syncState: serializer.fromJson<String>(json['syncState']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      json: serializer.fromJson<String>(json['json']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'localId': serializer.toJson<String>(localId),
      'ownerMatricule': serializer.toJson<String>(ownerMatricule),
      'numeroLocal': serializer.toJson<String?>(numeroLocal),
      'urgenceRef': serializer.toJson<String?>(urgenceRef),
      'serverId': serializer.toJson<int?>(serverId),
      'status': serializer.toJson<String>(status),
      'syncState': serializer.toJson<String>(syncState),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'json': serializer.toJson<String>(json),
    };
  }

  LocalVisite copyWith(
          {String? localId,
          String? ownerMatricule,
          Value<String?> numeroLocal = const Value.absent(),
          Value<String?> urgenceRef = const Value.absent(),
          Value<int?> serverId = const Value.absent(),
          String? status,
          String? syncState,
          DateTime? updatedAt,
          String? json}) =>
      LocalVisite(
        localId: localId ?? this.localId,
        ownerMatricule: ownerMatricule ?? this.ownerMatricule,
        numeroLocal: numeroLocal.present ? numeroLocal.value : this.numeroLocal,
        urgenceRef: urgenceRef.present ? urgenceRef.value : this.urgenceRef,
        serverId: serverId.present ? serverId.value : this.serverId,
        status: status ?? this.status,
        syncState: syncState ?? this.syncState,
        updatedAt: updatedAt ?? this.updatedAt,
        json: json ?? this.json,
      );
  LocalVisite copyWithCompanion(LocalVisitesCompanion data) {
    return LocalVisite(
      localId: data.localId.present ? data.localId.value : this.localId,
      ownerMatricule: data.ownerMatricule.present
          ? data.ownerMatricule.value
          : this.ownerMatricule,
      numeroLocal:
          data.numeroLocal.present ? data.numeroLocal.value : this.numeroLocal,
      urgenceRef:
          data.urgenceRef.present ? data.urgenceRef.value : this.urgenceRef,
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
      status: data.status.present ? data.status.value : this.status,
      syncState: data.syncState.present ? data.syncState.value : this.syncState,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      json: data.json.present ? data.json.value : this.json,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalVisite(')
          ..write('localId: $localId, ')
          ..write('ownerMatricule: $ownerMatricule, ')
          ..write('numeroLocal: $numeroLocal, ')
          ..write('urgenceRef: $urgenceRef, ')
          ..write('serverId: $serverId, ')
          ..write('status: $status, ')
          ..write('syncState: $syncState, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('json: $json')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(localId, ownerMatricule, numeroLocal,
      urgenceRef, serverId, status, syncState, updatedAt, json);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalVisite &&
          other.localId == this.localId &&
          other.ownerMatricule == this.ownerMatricule &&
          other.numeroLocal == this.numeroLocal &&
          other.urgenceRef == this.urgenceRef &&
          other.serverId == this.serverId &&
          other.status == this.status &&
          other.syncState == this.syncState &&
          other.updatedAt == this.updatedAt &&
          other.json == this.json);
}

class LocalVisitesCompanion extends UpdateCompanion<LocalVisite> {
  final Value<String> localId;
  final Value<String> ownerMatricule;
  final Value<String?> numeroLocal;
  final Value<String?> urgenceRef;
  final Value<int?> serverId;
  final Value<String> status;
  final Value<String> syncState;
  final Value<DateTime> updatedAt;
  final Value<String> json;
  final Value<int> rowid;
  const LocalVisitesCompanion({
    this.localId = const Value.absent(),
    this.ownerMatricule = const Value.absent(),
    this.numeroLocal = const Value.absent(),
    this.urgenceRef = const Value.absent(),
    this.serverId = const Value.absent(),
    this.status = const Value.absent(),
    this.syncState = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.json = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalVisitesCompanion.insert({
    required String localId,
    required String ownerMatricule,
    this.numeroLocal = const Value.absent(),
    this.urgenceRef = const Value.absent(),
    this.serverId = const Value.absent(),
    required String status,
    required String syncState,
    required DateTime updatedAt,
    required String json,
    this.rowid = const Value.absent(),
  })  : localId = Value(localId),
        ownerMatricule = Value(ownerMatricule),
        status = Value(status),
        syncState = Value(syncState),
        updatedAt = Value(updatedAt),
        json = Value(json);
  static Insertable<LocalVisite> custom({
    Expression<String>? localId,
    Expression<String>? ownerMatricule,
    Expression<String>? numeroLocal,
    Expression<String>? urgenceRef,
    Expression<int>? serverId,
    Expression<String>? status,
    Expression<String>? syncState,
    Expression<DateTime>? updatedAt,
    Expression<String>? json,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (localId != null) 'local_id': localId,
      if (ownerMatricule != null) 'owner_matricule': ownerMatricule,
      if (numeroLocal != null) 'numero_local': numeroLocal,
      if (urgenceRef != null) 'urgence_ref': urgenceRef,
      if (serverId != null) 'server_id': serverId,
      if (status != null) 'status': status,
      if (syncState != null) 'sync_state': syncState,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (json != null) 'json': json,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalVisitesCompanion copyWith(
      {Value<String>? localId,
      Value<String>? ownerMatricule,
      Value<String?>? numeroLocal,
      Value<String?>? urgenceRef,
      Value<int?>? serverId,
      Value<String>? status,
      Value<String>? syncState,
      Value<DateTime>? updatedAt,
      Value<String>? json,
      Value<int>? rowid}) {
    return LocalVisitesCompanion(
      localId: localId ?? this.localId,
      ownerMatricule: ownerMatricule ?? this.ownerMatricule,
      numeroLocal: numeroLocal ?? this.numeroLocal,
      urgenceRef: urgenceRef ?? this.urgenceRef,
      serverId: serverId ?? this.serverId,
      status: status ?? this.status,
      syncState: syncState ?? this.syncState,
      updatedAt: updatedAt ?? this.updatedAt,
      json: json ?? this.json,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (localId.present) {
      map['local_id'] = Variable<String>(localId.value);
    }
    if (ownerMatricule.present) {
      map['owner_matricule'] = Variable<String>(ownerMatricule.value);
    }
    if (numeroLocal.present) {
      map['numero_local'] = Variable<String>(numeroLocal.value);
    }
    if (urgenceRef.present) {
      map['urgence_ref'] = Variable<String>(urgenceRef.value);
    }
    if (serverId.present) {
      map['server_id'] = Variable<int>(serverId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (syncState.present) {
      map['sync_state'] = Variable<String>(syncState.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (json.present) {
      map['json'] = Variable<String>(json.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalVisitesCompanion(')
          ..write('localId: $localId, ')
          ..write('ownerMatricule: $ownerMatricule, ')
          ..write('numeroLocal: $numeroLocal, ')
          ..write('urgenceRef: $urgenceRef, ')
          ..write('serverId: $serverId, ')
          ..write('status: $status, ')
          ..write('syncState: $syncState, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('json: $json, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncOperationsTable extends SyncOperations
    with TableInfo<$SyncOperationsTable, SyncOperation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncOperationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _ownerMatriculeMeta =
      const VerificationMeta('ownerMatricule');
  @override
  late final GeneratedColumn<String> ownerMatricule = GeneratedColumn<String>(
      'owner_matricule', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _localIdMeta =
      const VerificationMeta('localId');
  @override
  late final GeneratedColumn<String> localId = GeneratedColumn<String>(
      'local_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _opMeta = const VerificationMeta('op');
  @override
  late final GeneratedColumn<String> op = GeneratedColumn<String>(
      'op', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _attemptsMeta =
      const VerificationMeta('attempts');
  @override
  late final GeneratedColumn<int> attempts = GeneratedColumn<int>(
      'attempts', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _lastErrorMeta =
      const VerificationMeta('lastError');
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
      'last_error', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _lastAttemptAtMeta =
      const VerificationMeta('lastAttemptAt');
  @override
  late final GeneratedColumn<DateTime> lastAttemptAt =
      GeneratedColumn<DateTime>('last_attempt_at', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        ownerMatricule,
        localId,
        op,
        attempts,
        lastError,
        createdAt,
        lastAttemptAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_operations';
  @override
  VerificationContext validateIntegrity(Insertable<SyncOperation> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('owner_matricule')) {
      context.handle(
          _ownerMatriculeMeta,
          ownerMatricule.isAcceptableOrUnknown(
              data['owner_matricule']!, _ownerMatriculeMeta));
    } else if (isInserting) {
      context.missing(_ownerMatriculeMeta);
    }
    if (data.containsKey('local_id')) {
      context.handle(_localIdMeta,
          localId.isAcceptableOrUnknown(data['local_id']!, _localIdMeta));
    } else if (isInserting) {
      context.missing(_localIdMeta);
    }
    if (data.containsKey('op')) {
      context.handle(_opMeta, op.isAcceptableOrUnknown(data['op']!, _opMeta));
    } else if (isInserting) {
      context.missing(_opMeta);
    }
    if (data.containsKey('attempts')) {
      context.handle(_attemptsMeta,
          attempts.isAcceptableOrUnknown(data['attempts']!, _attemptsMeta));
    }
    if (data.containsKey('last_error')) {
      context.handle(_lastErrorMeta,
          lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('last_attempt_at')) {
      context.handle(
          _lastAttemptAtMeta,
          lastAttemptAt.isAcceptableOrUnknown(
              data['last_attempt_at']!, _lastAttemptAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
        {localId, op},
      ];
  @override
  SyncOperation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncOperation(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      ownerMatricule: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}owner_matricule'])!,
      localId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}local_id'])!,
      op: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}op'])!,
      attempts: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}attempts'])!,
      lastError: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_error']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      lastAttemptAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_attempt_at']),
    );
  }

  @override
  $SyncOperationsTable createAlias(String alias) {
    return $SyncOperationsTable(attachedDatabase, alias);
  }
}

class SyncOperation extends DataClass implements Insertable<SyncOperation> {
  final int id;
  final String ownerMatricule;
  final String localId;

  /// `send` | `validate`.
  final String op;
  final int attempts;
  final String? lastError;
  final DateTime createdAt;
  final DateTime? lastAttemptAt;
  const SyncOperation(
      {required this.id,
      required this.ownerMatricule,
      required this.localId,
      required this.op,
      required this.attempts,
      this.lastError,
      required this.createdAt,
      this.lastAttemptAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['owner_matricule'] = Variable<String>(ownerMatricule);
    map['local_id'] = Variable<String>(localId);
    map['op'] = Variable<String>(op);
    map['attempts'] = Variable<int>(attempts);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || lastAttemptAt != null) {
      map['last_attempt_at'] = Variable<DateTime>(lastAttemptAt);
    }
    return map;
  }

  SyncOperationsCompanion toCompanion(bool nullToAbsent) {
    return SyncOperationsCompanion(
      id: Value(id),
      ownerMatricule: Value(ownerMatricule),
      localId: Value(localId),
      op: Value(op),
      attempts: Value(attempts),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      createdAt: Value(createdAt),
      lastAttemptAt: lastAttemptAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastAttemptAt),
    );
  }

  factory SyncOperation.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncOperation(
      id: serializer.fromJson<int>(json['id']),
      ownerMatricule: serializer.fromJson<String>(json['ownerMatricule']),
      localId: serializer.fromJson<String>(json['localId']),
      op: serializer.fromJson<String>(json['op']),
      attempts: serializer.fromJson<int>(json['attempts']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      lastAttemptAt: serializer.fromJson<DateTime?>(json['lastAttemptAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'ownerMatricule': serializer.toJson<String>(ownerMatricule),
      'localId': serializer.toJson<String>(localId),
      'op': serializer.toJson<String>(op),
      'attempts': serializer.toJson<int>(attempts),
      'lastError': serializer.toJson<String?>(lastError),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'lastAttemptAt': serializer.toJson<DateTime?>(lastAttemptAt),
    };
  }

  SyncOperation copyWith(
          {int? id,
          String? ownerMatricule,
          String? localId,
          String? op,
          int? attempts,
          Value<String?> lastError = const Value.absent(),
          DateTime? createdAt,
          Value<DateTime?> lastAttemptAt = const Value.absent()}) =>
      SyncOperation(
        id: id ?? this.id,
        ownerMatricule: ownerMatricule ?? this.ownerMatricule,
        localId: localId ?? this.localId,
        op: op ?? this.op,
        attempts: attempts ?? this.attempts,
        lastError: lastError.present ? lastError.value : this.lastError,
        createdAt: createdAt ?? this.createdAt,
        lastAttemptAt:
            lastAttemptAt.present ? lastAttemptAt.value : this.lastAttemptAt,
      );
  SyncOperation copyWithCompanion(SyncOperationsCompanion data) {
    return SyncOperation(
      id: data.id.present ? data.id.value : this.id,
      ownerMatricule: data.ownerMatricule.present
          ? data.ownerMatricule.value
          : this.ownerMatricule,
      localId: data.localId.present ? data.localId.value : this.localId,
      op: data.op.present ? data.op.value : this.op,
      attempts: data.attempts.present ? data.attempts.value : this.attempts,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      lastAttemptAt: data.lastAttemptAt.present
          ? data.lastAttemptAt.value
          : this.lastAttemptAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncOperation(')
          ..write('id: $id, ')
          ..write('ownerMatricule: $ownerMatricule, ')
          ..write('localId: $localId, ')
          ..write('op: $op, ')
          ..write('attempts: $attempts, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt, ')
          ..write('lastAttemptAt: $lastAttemptAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, ownerMatricule, localId, op, attempts,
      lastError, createdAt, lastAttemptAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncOperation &&
          other.id == this.id &&
          other.ownerMatricule == this.ownerMatricule &&
          other.localId == this.localId &&
          other.op == this.op &&
          other.attempts == this.attempts &&
          other.lastError == this.lastError &&
          other.createdAt == this.createdAt &&
          other.lastAttemptAt == this.lastAttemptAt);
}

class SyncOperationsCompanion extends UpdateCompanion<SyncOperation> {
  final Value<int> id;
  final Value<String> ownerMatricule;
  final Value<String> localId;
  final Value<String> op;
  final Value<int> attempts;
  final Value<String?> lastError;
  final Value<DateTime> createdAt;
  final Value<DateTime?> lastAttemptAt;
  const SyncOperationsCompanion({
    this.id = const Value.absent(),
    this.ownerMatricule = const Value.absent(),
    this.localId = const Value.absent(),
    this.op = const Value.absent(),
    this.attempts = const Value.absent(),
    this.lastError = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.lastAttemptAt = const Value.absent(),
  });
  SyncOperationsCompanion.insert({
    this.id = const Value.absent(),
    required String ownerMatricule,
    required String localId,
    required String op,
    this.attempts = const Value.absent(),
    this.lastError = const Value.absent(),
    required DateTime createdAt,
    this.lastAttemptAt = const Value.absent(),
  })  : ownerMatricule = Value(ownerMatricule),
        localId = Value(localId),
        op = Value(op),
        createdAt = Value(createdAt);
  static Insertable<SyncOperation> custom({
    Expression<int>? id,
    Expression<String>? ownerMatricule,
    Expression<String>? localId,
    Expression<String>? op,
    Expression<int>? attempts,
    Expression<String>? lastError,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? lastAttemptAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ownerMatricule != null) 'owner_matricule': ownerMatricule,
      if (localId != null) 'local_id': localId,
      if (op != null) 'op': op,
      if (attempts != null) 'attempts': attempts,
      if (lastError != null) 'last_error': lastError,
      if (createdAt != null) 'created_at': createdAt,
      if (lastAttemptAt != null) 'last_attempt_at': lastAttemptAt,
    });
  }

  SyncOperationsCompanion copyWith(
      {Value<int>? id,
      Value<String>? ownerMatricule,
      Value<String>? localId,
      Value<String>? op,
      Value<int>? attempts,
      Value<String?>? lastError,
      Value<DateTime>? createdAt,
      Value<DateTime?>? lastAttemptAt}) {
    return SyncOperationsCompanion(
      id: id ?? this.id,
      ownerMatricule: ownerMatricule ?? this.ownerMatricule,
      localId: localId ?? this.localId,
      op: op ?? this.op,
      attempts: attempts ?? this.attempts,
      lastError: lastError ?? this.lastError,
      createdAt: createdAt ?? this.createdAt,
      lastAttemptAt: lastAttemptAt ?? this.lastAttemptAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (ownerMatricule.present) {
      map['owner_matricule'] = Variable<String>(ownerMatricule.value);
    }
    if (localId.present) {
      map['local_id'] = Variable<String>(localId.value);
    }
    if (op.present) {
      map['op'] = Variable<String>(op.value);
    }
    if (attempts.present) {
      map['attempts'] = Variable<int>(attempts.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (lastAttemptAt.present) {
      map['last_attempt_at'] = Variable<DateTime>(lastAttemptAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncOperationsCompanion(')
          ..write('id: $id, ')
          ..write('ownerMatricule: $ownerMatricule, ')
          ..write('localId: $localId, ')
          ..write('op: $op, ')
          ..write('attempts: $attempts, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt, ')
          ..write('lastAttemptAt: $lastAttemptAt')
          ..write(')'))
        .toString();
  }
}

class $CountersTable extends Counters with TableInfo<$CountersTable, Counter> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CountersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
      'key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<int> value = GeneratedColumn<int>(
      'value', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'counters';
  @override
  VerificationContext validateIntegrity(Insertable<Counter> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
          _keyMeta, key.isAcceptableOrUnknown(data['key']!, _keyMeta));
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
          _valueMeta, value.isAcceptableOrUnknown(data['value']!, _valueMeta));
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  Counter map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Counter(
      key: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}key'])!,
      value: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}value'])!,
    );
  }

  @override
  $CountersTable createAlias(String alias) {
    return $CountersTable(attachedDatabase, alias);
  }
}

class Counter extends DataClass implements Insertable<Counter> {
  final String key;
  final int value;
  const Counter({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<int>(value);
    return map;
  }

  CountersCompanion toCompanion(bool nullToAbsent) {
    return CountersCompanion(
      key: Value(key),
      value: Value(value),
    );
  }

  factory Counter.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Counter(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<int>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<int>(value),
    };
  }

  Counter copyWith({String? key, int? value}) => Counter(
        key: key ?? this.key,
        value: value ?? this.value,
      );
  Counter copyWithCompanion(CountersCompanion data) {
    return Counter(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Counter(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Counter && other.key == this.key && other.value == this.value);
}

class CountersCompanion extends UpdateCompanion<Counter> {
  final Value<String> key;
  final Value<int> value;
  final Value<int> rowid;
  const CountersCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CountersCompanion.insert({
    required String key,
    required int value,
    this.rowid = const Value.absent(),
  })  : key = Value(key),
        value = Value(value);
  static Insertable<Counter> custom({
    Expression<String>? key,
    Expression<int>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CountersCompanion copyWith(
      {Value<String>? key, Value<int>? value, Value<int>? rowid}) {
    return CountersCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<int>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CountersCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $LocalUsersTable localUsers = $LocalUsersTable(this);
  late final $CachedAffairesTable cachedAffaires = $CachedAffairesTable(this);
  late final $LocalVisitesTable localVisites = $LocalVisitesTable(this);
  late final $SyncOperationsTable syncOperations = $SyncOperationsTable(this);
  late final $CountersTable counters = $CountersTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [localUsers, cachedAffaires, localVisites, syncOperations, counters];
}

typedef $$LocalUsersTableCreateCompanionBuilder = LocalUsersCompanion Function({
  required String matricule,
  required String profileJson,
  required DateTime lastOnlineLogin,
  Value<int> rowid,
});
typedef $$LocalUsersTableUpdateCompanionBuilder = LocalUsersCompanion Function({
  Value<String> matricule,
  Value<String> profileJson,
  Value<DateTime> lastOnlineLogin,
  Value<int> rowid,
});

class $$LocalUsersTableFilterComposer
    extends Composer<_$AppDatabase, $LocalUsersTable> {
  $$LocalUsersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get matricule => $composableBuilder(
      column: $table.matricule, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get profileJson => $composableBuilder(
      column: $table.profileJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastOnlineLogin => $composableBuilder(
      column: $table.lastOnlineLogin,
      builder: (column) => ColumnFilters(column));
}

class $$LocalUsersTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalUsersTable> {
  $$LocalUsersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get matricule => $composableBuilder(
      column: $table.matricule, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get profileJson => $composableBuilder(
      column: $table.profileJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastOnlineLogin => $composableBuilder(
      column: $table.lastOnlineLogin,
      builder: (column) => ColumnOrderings(column));
}

class $$LocalUsersTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalUsersTable> {
  $$LocalUsersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get matricule =>
      $composableBuilder(column: $table.matricule, builder: (column) => column);

  GeneratedColumn<String> get profileJson => $composableBuilder(
      column: $table.profileJson, builder: (column) => column);

  GeneratedColumn<DateTime> get lastOnlineLogin => $composableBuilder(
      column: $table.lastOnlineLogin, builder: (column) => column);
}

class $$LocalUsersTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LocalUsersTable,
    LocalUser,
    $$LocalUsersTableFilterComposer,
    $$LocalUsersTableOrderingComposer,
    $$LocalUsersTableAnnotationComposer,
    $$LocalUsersTableCreateCompanionBuilder,
    $$LocalUsersTableUpdateCompanionBuilder,
    (LocalUser, BaseReferences<_$AppDatabase, $LocalUsersTable, LocalUser>),
    LocalUser,
    PrefetchHooks Function()> {
  $$LocalUsersTableTableManager(_$AppDatabase db, $LocalUsersTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalUsersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalUsersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalUsersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> matricule = const Value.absent(),
            Value<String> profileJson = const Value.absent(),
            Value<DateTime> lastOnlineLogin = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalUsersCompanion(
            matricule: matricule,
            profileJson: profileJson,
            lastOnlineLogin: lastOnlineLogin,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String matricule,
            required String profileJson,
            required DateTime lastOnlineLogin,
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalUsersCompanion.insert(
            matricule: matricule,
            profileJson: profileJson,
            lastOnlineLogin: lastOnlineLogin,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$LocalUsersTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $LocalUsersTable,
    LocalUser,
    $$LocalUsersTableFilterComposer,
    $$LocalUsersTableOrderingComposer,
    $$LocalUsersTableAnnotationComposer,
    $$LocalUsersTableCreateCompanionBuilder,
    $$LocalUsersTableUpdateCompanionBuilder,
    (LocalUser, BaseReferences<_$AppDatabase, $LocalUsersTable, LocalUser>),
    LocalUser,
    PrefetchHooks Function()>;
typedef $$CachedAffairesTableCreateCompanionBuilder = CachedAffairesCompanion
    Function({
  required String ownerMatricule,
  required String code,
  required String json,
  required DateTime syncedAt,
  Value<int> rowid,
});
typedef $$CachedAffairesTableUpdateCompanionBuilder = CachedAffairesCompanion
    Function({
  Value<String> ownerMatricule,
  Value<String> code,
  Value<String> json,
  Value<DateTime> syncedAt,
  Value<int> rowid,
});

class $$CachedAffairesTableFilterComposer
    extends Composer<_$AppDatabase, $CachedAffairesTable> {
  $$CachedAffairesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get ownerMatricule => $composableBuilder(
      column: $table.ownerMatricule,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get code => $composableBuilder(
      column: $table.code, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get json => $composableBuilder(
      column: $table.json, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get syncedAt => $composableBuilder(
      column: $table.syncedAt, builder: (column) => ColumnFilters(column));
}

class $$CachedAffairesTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedAffairesTable> {
  $$CachedAffairesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get ownerMatricule => $composableBuilder(
      column: $table.ownerMatricule,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get code => $composableBuilder(
      column: $table.code, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get json => $composableBuilder(
      column: $table.json, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get syncedAt => $composableBuilder(
      column: $table.syncedAt, builder: (column) => ColumnOrderings(column));
}

class $$CachedAffairesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedAffairesTable> {
  $$CachedAffairesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get ownerMatricule => $composableBuilder(
      column: $table.ownerMatricule, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get json =>
      $composableBuilder(column: $table.json, builder: (column) => column);

  GeneratedColumn<DateTime> get syncedAt =>
      $composableBuilder(column: $table.syncedAt, builder: (column) => column);
}

class $$CachedAffairesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CachedAffairesTable,
    CachedAffaire,
    $$CachedAffairesTableFilterComposer,
    $$CachedAffairesTableOrderingComposer,
    $$CachedAffairesTableAnnotationComposer,
    $$CachedAffairesTableCreateCompanionBuilder,
    $$CachedAffairesTableUpdateCompanionBuilder,
    (
      CachedAffaire,
      BaseReferences<_$AppDatabase, $CachedAffairesTable, CachedAffaire>
    ),
    CachedAffaire,
    PrefetchHooks Function()> {
  $$CachedAffairesTableTableManager(
      _$AppDatabase db, $CachedAffairesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedAffairesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedAffairesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedAffairesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> ownerMatricule = const Value.absent(),
            Value<String> code = const Value.absent(),
            Value<String> json = const Value.absent(),
            Value<DateTime> syncedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedAffairesCompanion(
            ownerMatricule: ownerMatricule,
            code: code,
            json: json,
            syncedAt: syncedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String ownerMatricule,
            required String code,
            required String json,
            required DateTime syncedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedAffairesCompanion.insert(
            ownerMatricule: ownerMatricule,
            code: code,
            json: json,
            syncedAt: syncedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CachedAffairesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CachedAffairesTable,
    CachedAffaire,
    $$CachedAffairesTableFilterComposer,
    $$CachedAffairesTableOrderingComposer,
    $$CachedAffairesTableAnnotationComposer,
    $$CachedAffairesTableCreateCompanionBuilder,
    $$CachedAffairesTableUpdateCompanionBuilder,
    (
      CachedAffaire,
      BaseReferences<_$AppDatabase, $CachedAffairesTable, CachedAffaire>
    ),
    CachedAffaire,
    PrefetchHooks Function()>;
typedef $$LocalVisitesTableCreateCompanionBuilder = LocalVisitesCompanion
    Function({
  required String localId,
  required String ownerMatricule,
  Value<String?> numeroLocal,
  Value<String?> urgenceRef,
  Value<int?> serverId,
  required String status,
  required String syncState,
  required DateTime updatedAt,
  required String json,
  Value<int> rowid,
});
typedef $$LocalVisitesTableUpdateCompanionBuilder = LocalVisitesCompanion
    Function({
  Value<String> localId,
  Value<String> ownerMatricule,
  Value<String?> numeroLocal,
  Value<String?> urgenceRef,
  Value<int?> serverId,
  Value<String> status,
  Value<String> syncState,
  Value<DateTime> updatedAt,
  Value<String> json,
  Value<int> rowid,
});

class $$LocalVisitesTableFilterComposer
    extends Composer<_$AppDatabase, $LocalVisitesTable> {
  $$LocalVisitesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get localId => $composableBuilder(
      column: $table.localId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get ownerMatricule => $composableBuilder(
      column: $table.ownerMatricule,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get numeroLocal => $composableBuilder(
      column: $table.numeroLocal, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get urgenceRef => $composableBuilder(
      column: $table.urgenceRef, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get serverId => $composableBuilder(
      column: $table.serverId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncState => $composableBuilder(
      column: $table.syncState, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get json => $composableBuilder(
      column: $table.json, builder: (column) => ColumnFilters(column));
}

class $$LocalVisitesTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalVisitesTable> {
  $$LocalVisitesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get localId => $composableBuilder(
      column: $table.localId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get ownerMatricule => $composableBuilder(
      column: $table.ownerMatricule,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get numeroLocal => $composableBuilder(
      column: $table.numeroLocal, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get urgenceRef => $composableBuilder(
      column: $table.urgenceRef, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get serverId => $composableBuilder(
      column: $table.serverId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncState => $composableBuilder(
      column: $table.syncState, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get json => $composableBuilder(
      column: $table.json, builder: (column) => ColumnOrderings(column));
}

class $$LocalVisitesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalVisitesTable> {
  $$LocalVisitesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get localId =>
      $composableBuilder(column: $table.localId, builder: (column) => column);

  GeneratedColumn<String> get ownerMatricule => $composableBuilder(
      column: $table.ownerMatricule, builder: (column) => column);

  GeneratedColumn<String> get numeroLocal => $composableBuilder(
      column: $table.numeroLocal, builder: (column) => column);

  GeneratedColumn<String> get urgenceRef => $composableBuilder(
      column: $table.urgenceRef, builder: (column) => column);

  GeneratedColumn<int> get serverId =>
      $composableBuilder(column: $table.serverId, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get syncState =>
      $composableBuilder(column: $table.syncState, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get json =>
      $composableBuilder(column: $table.json, builder: (column) => column);
}

class $$LocalVisitesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LocalVisitesTable,
    LocalVisite,
    $$LocalVisitesTableFilterComposer,
    $$LocalVisitesTableOrderingComposer,
    $$LocalVisitesTableAnnotationComposer,
    $$LocalVisitesTableCreateCompanionBuilder,
    $$LocalVisitesTableUpdateCompanionBuilder,
    (
      LocalVisite,
      BaseReferences<_$AppDatabase, $LocalVisitesTable, LocalVisite>
    ),
    LocalVisite,
    PrefetchHooks Function()> {
  $$LocalVisitesTableTableManager(_$AppDatabase db, $LocalVisitesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalVisitesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalVisitesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalVisitesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> localId = const Value.absent(),
            Value<String> ownerMatricule = const Value.absent(),
            Value<String?> numeroLocal = const Value.absent(),
            Value<String?> urgenceRef = const Value.absent(),
            Value<int?> serverId = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String> syncState = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<String> json = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalVisitesCompanion(
            localId: localId,
            ownerMatricule: ownerMatricule,
            numeroLocal: numeroLocal,
            urgenceRef: urgenceRef,
            serverId: serverId,
            status: status,
            syncState: syncState,
            updatedAt: updatedAt,
            json: json,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String localId,
            required String ownerMatricule,
            Value<String?> numeroLocal = const Value.absent(),
            Value<String?> urgenceRef = const Value.absent(),
            Value<int?> serverId = const Value.absent(),
            required String status,
            required String syncState,
            required DateTime updatedAt,
            required String json,
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalVisitesCompanion.insert(
            localId: localId,
            ownerMatricule: ownerMatricule,
            numeroLocal: numeroLocal,
            urgenceRef: urgenceRef,
            serverId: serverId,
            status: status,
            syncState: syncState,
            updatedAt: updatedAt,
            json: json,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$LocalVisitesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $LocalVisitesTable,
    LocalVisite,
    $$LocalVisitesTableFilterComposer,
    $$LocalVisitesTableOrderingComposer,
    $$LocalVisitesTableAnnotationComposer,
    $$LocalVisitesTableCreateCompanionBuilder,
    $$LocalVisitesTableUpdateCompanionBuilder,
    (
      LocalVisite,
      BaseReferences<_$AppDatabase, $LocalVisitesTable, LocalVisite>
    ),
    LocalVisite,
    PrefetchHooks Function()>;
typedef $$SyncOperationsTableCreateCompanionBuilder = SyncOperationsCompanion
    Function({
  Value<int> id,
  required String ownerMatricule,
  required String localId,
  required String op,
  Value<int> attempts,
  Value<String?> lastError,
  required DateTime createdAt,
  Value<DateTime?> lastAttemptAt,
});
typedef $$SyncOperationsTableUpdateCompanionBuilder = SyncOperationsCompanion
    Function({
  Value<int> id,
  Value<String> ownerMatricule,
  Value<String> localId,
  Value<String> op,
  Value<int> attempts,
  Value<String?> lastError,
  Value<DateTime> createdAt,
  Value<DateTime?> lastAttemptAt,
});

class $$SyncOperationsTableFilterComposer
    extends Composer<_$AppDatabase, $SyncOperationsTable> {
  $$SyncOperationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get ownerMatricule => $composableBuilder(
      column: $table.ownerMatricule,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get localId => $composableBuilder(
      column: $table.localId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get op => $composableBuilder(
      column: $table.op, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get attempts => $composableBuilder(
      column: $table.attempts, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastError => $composableBuilder(
      column: $table.lastError, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastAttemptAt => $composableBuilder(
      column: $table.lastAttemptAt, builder: (column) => ColumnFilters(column));
}

class $$SyncOperationsTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncOperationsTable> {
  $$SyncOperationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get ownerMatricule => $composableBuilder(
      column: $table.ownerMatricule,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get localId => $composableBuilder(
      column: $table.localId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get op => $composableBuilder(
      column: $table.op, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get attempts => $composableBuilder(
      column: $table.attempts, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastError => $composableBuilder(
      column: $table.lastError, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastAttemptAt => $composableBuilder(
      column: $table.lastAttemptAt,
      builder: (column) => ColumnOrderings(column));
}

class $$SyncOperationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncOperationsTable> {
  $$SyncOperationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get ownerMatricule => $composableBuilder(
      column: $table.ownerMatricule, builder: (column) => column);

  GeneratedColumn<String> get localId =>
      $composableBuilder(column: $table.localId, builder: (column) => column);

  GeneratedColumn<String> get op =>
      $composableBuilder(column: $table.op, builder: (column) => column);

  GeneratedColumn<int> get attempts =>
      $composableBuilder(column: $table.attempts, builder: (column) => column);

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get lastAttemptAt => $composableBuilder(
      column: $table.lastAttemptAt, builder: (column) => column);
}

class $$SyncOperationsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SyncOperationsTable,
    SyncOperation,
    $$SyncOperationsTableFilterComposer,
    $$SyncOperationsTableOrderingComposer,
    $$SyncOperationsTableAnnotationComposer,
    $$SyncOperationsTableCreateCompanionBuilder,
    $$SyncOperationsTableUpdateCompanionBuilder,
    (
      SyncOperation,
      BaseReferences<_$AppDatabase, $SyncOperationsTable, SyncOperation>
    ),
    SyncOperation,
    PrefetchHooks Function()> {
  $$SyncOperationsTableTableManager(
      _$AppDatabase db, $SyncOperationsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncOperationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncOperationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncOperationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> ownerMatricule = const Value.absent(),
            Value<String> localId = const Value.absent(),
            Value<String> op = const Value.absent(),
            Value<int> attempts = const Value.absent(),
            Value<String?> lastError = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime?> lastAttemptAt = const Value.absent(),
          }) =>
              SyncOperationsCompanion(
            id: id,
            ownerMatricule: ownerMatricule,
            localId: localId,
            op: op,
            attempts: attempts,
            lastError: lastError,
            createdAt: createdAt,
            lastAttemptAt: lastAttemptAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String ownerMatricule,
            required String localId,
            required String op,
            Value<int> attempts = const Value.absent(),
            Value<String?> lastError = const Value.absent(),
            required DateTime createdAt,
            Value<DateTime?> lastAttemptAt = const Value.absent(),
          }) =>
              SyncOperationsCompanion.insert(
            id: id,
            ownerMatricule: ownerMatricule,
            localId: localId,
            op: op,
            attempts: attempts,
            lastError: lastError,
            createdAt: createdAt,
            lastAttemptAt: lastAttemptAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SyncOperationsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SyncOperationsTable,
    SyncOperation,
    $$SyncOperationsTableFilterComposer,
    $$SyncOperationsTableOrderingComposer,
    $$SyncOperationsTableAnnotationComposer,
    $$SyncOperationsTableCreateCompanionBuilder,
    $$SyncOperationsTableUpdateCompanionBuilder,
    (
      SyncOperation,
      BaseReferences<_$AppDatabase, $SyncOperationsTable, SyncOperation>
    ),
    SyncOperation,
    PrefetchHooks Function()>;
typedef $$CountersTableCreateCompanionBuilder = CountersCompanion Function({
  required String key,
  required int value,
  Value<int> rowid,
});
typedef $$CountersTableUpdateCompanionBuilder = CountersCompanion Function({
  Value<String> key,
  Value<int> value,
  Value<int> rowid,
});

class $$CountersTableFilterComposer
    extends Composer<_$AppDatabase, $CountersTable> {
  $$CountersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
      column: $table.key, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnFilters(column));
}

class $$CountersTableOrderingComposer
    extends Composer<_$AppDatabase, $CountersTable> {
  $$CountersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
      column: $table.key, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnOrderings(column));
}

class $$CountersTableAnnotationComposer
    extends Composer<_$AppDatabase, $CountersTable> {
  $$CountersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<int> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$CountersTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CountersTable,
    Counter,
    $$CountersTableFilterComposer,
    $$CountersTableOrderingComposer,
    $$CountersTableAnnotationComposer,
    $$CountersTableCreateCompanionBuilder,
    $$CountersTableUpdateCompanionBuilder,
    (Counter, BaseReferences<_$AppDatabase, $CountersTable, Counter>),
    Counter,
    PrefetchHooks Function()> {
  $$CountersTableTableManager(_$AppDatabase db, $CountersTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CountersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CountersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CountersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<int> value = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CountersCompanion(
            key: key,
            value: value,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String key,
            required int value,
            Value<int> rowid = const Value.absent(),
          }) =>
              CountersCompanion.insert(
            key: key,
            value: value,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CountersTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CountersTable,
    Counter,
    $$CountersTableFilterComposer,
    $$CountersTableOrderingComposer,
    $$CountersTableAnnotationComposer,
    $$CountersTableCreateCompanionBuilder,
    $$CountersTableUpdateCompanionBuilder,
    (Counter, BaseReferences<_$AppDatabase, $CountersTable, Counter>),
    Counter,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$LocalUsersTableTableManager get localUsers =>
      $$LocalUsersTableTableManager(_db, _db.localUsers);
  $$CachedAffairesTableTableManager get cachedAffaires =>
      $$CachedAffairesTableTableManager(_db, _db.cachedAffaires);
  $$LocalVisitesTableTableManager get localVisites =>
      $$LocalVisitesTableTableManager(_db, _db.localVisites);
  $$SyncOperationsTableTableManager get syncOperations =>
      $$SyncOperationsTableTableManager(_db, _db.syncOperations);
  $$CountersTableTableManager get counters =>
      $$CountersTableTableManager(_db, _db.counters);
}
