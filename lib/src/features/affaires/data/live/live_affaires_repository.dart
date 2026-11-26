import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/di/environments.dart';
import '../../../../core/network/affaire_site_privilege.dart';
import '../../../../core/network/api_failure.dart';
import '../../../../core/network/json_map.dart';
import '../../../../core/security/session_scope.dart';
import '../../domain/entities/affaire.dart';
import '../../domain/repositories/affaires_repository.dart';

/// Affairs from `GET /api/affaires/version2` (`AffaireController::indexV2`),
/// after `GET /api/privilege/affaire_site`. Response:
/// `{message, data: {affaires: [ListeAffairesResource], pagination: {per_page,
/// page, lastPage, total}}}`. All pages are downloaded. Cached in SQLite
/// (`cached_affaires`, per engineer): offline sessions and an unreachable
/// server read the cache.
///
/// `affaire-details` is deliberately not used: that GET writes `TuserSite`
/// rows on the server.
@live
@LazySingleton(as: AffairesRepository)
class LiveAffairesRepository implements AffairesRepository {
  LiveAffairesRepository(this._dio, this._db, this._session);

  final Dio _dio;
  final AppDatabase _db;
  final SessionScope _session;

  /// Matches the RDEX default (`AffaireController::indexV2`); pages are
  /// fetched until `lastPage`.
  static const _perPage = 10;

  static const _maxPages = 100;

  List<Affaire>? _cache;

  @override
  Future<List<Affaire>> fetchAll() async {
    // Never serve a previous engineer's list.
    _cache = null;
    if (_session.offline) return _cache = await _readCache();
    try {
      return _cache = await _download();
    } on ApiFailure catch (failure) {
      if (failure is! ApiUnreachable && failure is! ApiTimeout) rethrow;
      final cached = await _readCache();
      if (cached.isEmpty) rethrow;
      return _cache = cached;
    }
  }

  String get _owner => (_session.matricule ?? '_anonymous').toUpperCase();

  Future<List<Affaire>> _readCache() async {
    final rows = await (_db.select(_db.cachedAffaires)
          ..where((a) => a.ownerMatricule.equals(_owner)))
        .get();
    return [
      for (final r in rows)
        Affaire.fromJson(jsonDecode(r.json) as Map<String, dynamic>),
    ]..sort((a, b) => b.year.compareTo(a.year));
  }

  Future<List<Affaire>> _download() async {
    final scope = await loadAffaireSiteScope(_dio);
    final query = _affairesQuery(scope);
    final byCode = <String, Affaire>{};
    await _fetchAffairesVersion2(query, byCode);
    // 2. Affairs of the reports the engineer can see (`visites-dashboard`
    //    embeds each report's AffaireResource): an affair with reports is
    //    listed even when the `affaire_site` privilege returns nothing.
    try {
      final response = await guardApi(
        () => _dio.get<Map<String, dynamic>>(
          'visites-dashboard',
          queryParameters: {
            'page': 1,
            'per_page': 100,
            'sort_by': 'id',
            'order': 'desc',
            'filter': '',
            'filter_by_etat': 'tous',
          },
        ),
      );
      for (final visite in jsonMapRows(response.data?['data'])) {
        final a = AffaireDto.toAffaire(asJsonMap(visite['affaire']));
        if (a.code.isNotEmpty) byCode.putIfAbsent(a.code, () => a);
      }
    } on ApiFailure {
      // Complement only: the affairs list above stays valid.
    }
    final affaires = byCode.values.toList();
    final now = DateTime.now();
    await _db.transaction(() async {
      // Replace this engineer's cache with the server list (the server is
      // the source of truth for affairs; reports are never touched here).
      await (_db.delete(_db.cachedAffaires)
            ..where((a) => a.ownerMatricule.equals(_owner)))
          .go();
      await _db.batch(
        (b) => b.insertAll(_db.cachedAffaires, [
          for (final a in affaires)
            CachedAffairesCompanion.insert(
              ownerMatricule: _owner,
              code: a.code,
              json: jsonEncode(a.toJson()),
              syncedAt: now,
            ),
        ]),
      );
    });
    return affaires;
  }

  Map<String, Object?> _affairesQuery(AffaireSiteScope scope) {
    final visibilite = scope.visibilite;
    final structure = scope.structureCode ??
        ((visibilite == 'L' || visibilite == 'P')
            ? _session.structureCode
            : null);
    return {
      'per_page': _perPage,
      if (scope.direction != null) 'direction': scope.direction!,
      if (structure != null && structure.isNotEmpty)
        'structure': {'code': structure},
    };
  }

  Future<void> _fetchAffairesVersion2(
    Map<String, Object?> baseQuery,
    Map<String, Affaire> byCode,
  ) async {
    var page = 1;
    var lastPage = 1;
    do {
      final response = await guardApi(
        () => _dio.get<Map<String, dynamic>>(
          'affaires/version2',
          queryParameters: {...baseQuery, 'page': page},
        ),
      );
      final data = asJsonMap(asJsonMap(response.data)['data']);
      final rows = jsonMapRows(data['affaires']);
      final pagination = asJsonMap(data['pagination']);
      final total = pagination['total'];
      for (final row in rows) {
        final a = AffaireDto.toAffaire(row);
        if (a.code.isNotEmpty) byCode[a.code] = a;
      }
      if (page == 1 && rows.isEmpty && total is num && total.toInt() > 0) {
        throw const ApiUnexpected(
          'Affaires present on the server but not readable in the app response',
        );
      }
      lastPage = _pageInt(pagination['lastPage']) ?? lastPage;
      page++;
    } while (page <= lastPage && page <= _maxPages);
  }

  static int? _pageInt(Object? value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse('$value');
  }

  @override
  Future<Affaire?> findByCode(String code) async {
    final affaires = _cache ?? await fetchAll();
    for (final a in affaires) {
      if (a.code == code) return a;
    }
    return null;
  }
}

/// Maps `AffaireResource` (+ `sitesCollection` of `SiteResource`).
abstract final class AffaireDto {
  static Affaire toAffaire(Map<String, dynamic> json) {
    if (json.isEmpty) {
      return const Affaire(
        code: '',
        title: '',
        agency: '',
        region: '',
        year: 0,
        sites: [],
      );
    }
    final code = _text(json['codeAffaire']) ??
        _text(json['Code_Affaire']) ??
        _text(json['code_affaire']) ??
        '';
    final sitesRaw = json['sitesCollection'] ?? json['sites'];
    final sitesList = sitesRaw is Map ? sitesRaw['data'] : sitesRaw;
    return Affaire(
      code: code,
      title: _text(json['intituleAffaire']) ??
          _text(json['IntituleAffaire']) ??
          _text(json['intitule_affaire']) ??
          '',
      agency: _text(json['nomAgence']) ??
          _text(json['nom_agence']) ??
          _text(json['nomAgence']) ??
          '',
      region: _text(json['direction']) ?? _text(json['Nom_DR']) ?? '',
      year: _year(json['dateCreationAffaire'] ?? json['annee']),
      clientName: _text(json['maitreOuvrage']),
      operationTitle:
          _text(json['intituleOperation']) ?? _text(json['IntituleOperation']),
      sites: [
        if (sitesList is List)
          for (final s in sitesList)
            if (s is Map) site(asJsonMap(s), code),
      ],
    );
  }

  static Site site(Map<String, dynamic> json, String affaireCode) {
    final address = [
      _text(json['adress_proj']),
      _text(json['Commune']),
      _text(json['Wilaya']),
    ].whereType<String>().join(', ');
    return Site(
      code: _text(json['Code_Site']) ?? '',
      affaireCode: _text(json['Code_Affaire']) ?? affaireCode,
      address: address,
      latitude: double.tryParse('${json['Latitude'] ?? ''}'),
      longitude: double.tryParse('${json['Longitude'] ?? ''}'),
    );
  }

  /// `dateCreationAffaire` is usually `d/m/Y`; `annee` may be a plain year.
  static int _year(Object? value) {
    final text = '${value ?? ''}'.trim();
    if (text.isEmpty) return 0;
    final parts = text.split('/');
    if (parts.length == 3) return int.tryParse(parts[2]) ?? 0;
    return int.tryParse(text) ?? 0;
  }

  static String? _text(Object? value) {
    if (value == null) return null;
    final text = '$value'.trim();
    return text.isEmpty ? null : text;
  }
}
