// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'visite.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VisiteContext _$VisiteContextFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_VisiteContext',
      json,
      ($checkedConvert) {
        final val = _VisiteContext(
          affaireCode: $checkedConvert('affaireCode', (v) => v as String),
          siteCode: $checkedConvert('siteCode', (v) => v as String),
          affaireTitle: $checkedConvert('affaireTitle', (v) => v as String?),
          operationTitle:
              $checkedConvert('operationTitle', (v) => v as String?),
          clientName: $checkedConvert('clientName', (v) => v as String?),
          structureName: $checkedConvert('structureName', (v) => v as String?),
          chargeAffaire: $checkedConvert('chargeAffaire', (v) => v as String?),
          refBrd: $checkedConvert('refBrd', (v) => v as String?),
          siteAddress: $checkedConvert('siteAddress', (v) => v as String?),
        );
        return val;
      },
    );

Map<String, dynamic> _$VisiteContextToJson(_VisiteContext instance) =>
    <String, dynamic>{
      'affaireCode': instance.affaireCode,
      'siteCode': instance.siteCode,
      'affaireTitle': instance.affaireTitle,
      'operationTitle': instance.operationTitle,
      'clientName': instance.clientName,
      'structureName': instance.structureName,
      'chargeAffaire': instance.chargeAffaire,
      'refBrd': instance.refBrd,
      'siteAddress': instance.siteAddress,
    };

_VisiteHeader _$VisiteHeaderFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_VisiteHeader',
      json,
      ($checkedConvert) {
        final val = _VisiteHeader(
          dateDebut: $checkedConvert('dateDebut',
              (v) => v == null ? null : DateTime.parse(v as String)),
          dateFin: $checkedConvert(
              'dateFin', (v) => v == null ? null : DateTime.parse(v as String)),
          dureeVisite: $checkedConvert('dureeVisite', (v) => v as String?),
          latitude: $checkedConvert('latitude', (v) => v as String?),
          longitude: $checkedConvert('longitude', (v) => v as String?),
          distance: $checkedConvert('distance', (v) => v as String?),
          contraintesRencontrees: $checkedConvert(
              'contraintesRencontrees', (v) => v as String? ?? ''),
          contraintesRencontreesOuiNon: $checkedConvert(
              'contraintesRencontreesOuiNon', (v) => v as String?),
          refLettreCommande:
              $checkedConvert('refLettreCommande', (v) => v as String? ?? ''),
          autreRecueilInformations: $checkedConvert(
              'autreRecueilInformations', (v) => v as String? ?? ''),
          autreObservation:
              $checkedConvert('autreObservation', (v) => v as String? ?? ''),
          autrePerspectif:
              $checkedConvert('autrePerspectif', (v) => v as String? ?? ''),
          commentaire1:
              $checkedConvert('commentaire1', (v) => v as String? ?? ''),
          commentaire2:
              $checkedConvert('commentaire2', (v) => v as String? ?? ''),
        );
        return val;
      },
    );

Map<String, dynamic> _$VisiteHeaderToJson(_VisiteHeader instance) =>
    <String, dynamic>{
      'dateDebut': instance.dateDebut?.toIso8601String(),
      'dateFin': instance.dateFin?.toIso8601String(),
      'dureeVisite': instance.dureeVisite,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'distance': instance.distance,
      'contraintesRencontrees': instance.contraintesRencontrees,
      'contraintesRencontreesOuiNon': instance.contraintesRencontreesOuiNon,
      'refLettreCommande': instance.refLettreCommande,
      'autreRecueilInformations': instance.autreRecueilInformations,
      'autreObservation': instance.autreObservation,
      'autrePerspectif': instance.autrePerspectif,
      'commentaire1': instance.commentaire1,
      'commentaire2': instance.commentaire2,
    };

_VisitePresence _$VisitePresenceFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_VisitePresence',
      json,
      ($checkedConvert) {
        final val = _VisitePresence(
          nomPrenom: $checkedConvert('nomPrenom', (v) => v as String? ?? ''),
          organisme: $checkedConvert('organisme', (v) => v as String? ?? ''),
          fonction: $checkedConvert('fonction', (v) => v as String? ?? ''),
          coordonnees:
              $checkedConvert('coordonnees', (v) => v as String? ?? ''),
          email: $checkedConvert('email', (v) => v as String? ?? ''),
          tel: $checkedConvert('tel', (v) => v as String? ?? ''),
        );
        return val;
      },
    );

Map<String, dynamic> _$VisitePresenceToJson(_VisitePresence instance) =>
    <String, dynamic>{
      'nomPrenom': instance.nomPrenom,
      'organisme': instance.organisme,
      'fonction': instance.fonction,
      'coordonnees': instance.coordonnees,
      'email': instance.email,
      'tel': instance.tel,
    };

_VisiteBloc _$VisiteBlocFromJson(Map<String, dynamic> json) => $checkedCreate(
      '_VisiteBloc',
      json,
      ($checkedConvert) {
        final val = _VisiteBloc(
          designation:
              $checkedConvert('designation', (v) => v as String? ?? ''),
          typologie: $checkedConvert('typologie', (v) => v as String? ?? ''),
          emprise: $checkedConvert('emprise', (v) => v as String? ?? ''),
          niveauBloc: $checkedConvert('niveauBloc', (v) => v as String? ?? ''),
          nombreBloc: $checkedConvert('nombreBloc', (v) => v as String? ?? ''),
          typeBloc: $checkedConvert(
              'typeBloc', (v) => v as String? ?? BlocTypes.batiment),
          typeAutreOuvrage:
              $checkedConvert('typeAutreOuvrage', (v) => v as String?),
        );
        return val;
      },
    );

Map<String, dynamic> _$VisiteBlocToJson(_VisiteBloc instance) =>
    <String, dynamic>{
      'designation': instance.designation,
      'typologie': instance.typologie,
      'emprise': instance.emprise,
      'niveauBloc': instance.niveauBloc,
      'nombreBloc': instance.nombreBloc,
      'typeBloc': instance.typeBloc,
      'typeAutreOuvrage': instance.typeAutreOuvrage,
    };

_ChecklistAnswer _$ChecklistAnswerFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_ChecklistAnswer',
      json,
      ($checkedConvert) {
        final val = _ChecklistAnswer(
          appreciation: $checkedConvert('appreciation', (v) => v as String?),
          recueilInformations:
              $checkedConvert('recueilInformations', (v) => v as String?),
          recommendations:
              $checkedConvert('recommendations', (v) => v as String?),
          observations: $checkedConvert('observations', (v) => v as String?),
          elementConcerne:
              $checkedConvert('elementConcerne', (v) => v as String?),
          refLocalisation:
              $checkedConvert('refLocalisation', (v) => v as String?),
        );
        return val;
      },
    );

Map<String, dynamic> _$ChecklistAnswerToJson(_ChecklistAnswer instance) =>
    <String, dynamic>{
      'appreciation': instance.appreciation,
      'recueilInformations': instance.recueilInformations,
      'recommendations': instance.recommendations,
      'observations': instance.observations,
      'elementConcerne': instance.elementConcerne,
      'refLocalisation': instance.refLocalisation,
    };

_VisitePhoto _$VisitePhotoFromJson(Map<String, dynamic> json) => $checkedCreate(
      '_VisitePhoto',
      json,
      ($checkedConvert) {
        final val = _VisitePhoto(
          localPath: $checkedConvert('localPath', (v) => v as String?),
          remoteUrl: $checkedConvert('remoteUrl', (v) => v as String?),
          changed: $checkedConvert('changed', (v) => v as bool? ?? false),
        );
        return val;
      },
    );

Map<String, dynamic> _$VisitePhotoToJson(_VisitePhoto instance) =>
    <String, dynamic>{
      'localPath': instance.localPath,
      'remoteUrl': instance.remoteUrl,
      'changed': instance.changed,
    };

_VisiteDraft _$VisiteDraftFromJson(Map<String, dynamic> json) => $checkedCreate(
      '_VisiteDraft',
      json,
      ($checkedConvert) {
        final val = _VisiteDraft(
          localId: $checkedConvert('localId', (v) => v as String),
          context: $checkedConvert('context',
              (v) => VisiteContext.fromJson(v as Map<String, dynamic>)),
          createdAt:
              $checkedConvert('createdAt', (v) => DateTime.parse(v as String)),
          updatedAt:
              $checkedConvert('updatedAt', (v) => DateTime.parse(v as String)),
          numeroVisite:
              $checkedConvert('numeroVisite', (v) => (v as num?)?.toInt() ?? 1),
          header: $checkedConvert(
              'header',
              (v) => v == null
                  ? const VisiteHeader()
                  : VisiteHeader.fromJson(v as Map<String, dynamic>)),
          presences: $checkedConvert(
              'presences',
              (v) =>
                  (v as List<dynamic>?)
                      ?.map((e) =>
                          VisitePresence.fromJson(e as Map<String, dynamic>))
                      .toList() ??
                  const <VisitePresence>[]),
          blocs: $checkedConvert(
              'blocs',
              (v) =>
                  (v as List<dynamic>?)
                      ?.map(
                          (e) => VisiteBloc.fromJson(e as Map<String, dynamic>))
                      .toList() ??
                  const <VisiteBloc>[]),
          checklist: $checkedConvert(
              'checklist',
              (v) =>
                  (v as List<dynamic>?)
                      ?.map((e) =>
                          ChecklistAnswer.fromJson(e as Map<String, dynamic>))
                      .toList() ??
                  const <ChecklistAnswer>[]),
          photo1: $checkedConvert(
              'photo1',
              (v) => v == null
                  ? const VisitePhoto()
                  : VisitePhoto.fromJson(v as Map<String, dynamic>)),
          photo2: $checkedConvert(
              'photo2',
              (v) => v == null
                  ? const VisitePhoto()
                  : VisitePhoto.fromJson(v as Map<String, dynamic>)),
          serverId: $checkedConvert('serverId', (v) => (v as num?)?.toInt()),
          encryptId: $checkedConvert('encryptId', (v) => v as String?),
          status: $checkedConvert(
              'status',
              (v) =>
                  $enumDecodeNullable(_$VisiteStatusEnumMap, v) ??
                  VisiteStatus.brouillon),
          syncState: $checkedConvert(
              'syncState',
              (v) =>
                  $enumDecodeNullable(_$VisiteSyncStateEnumMap, v) ??
                  VisiteSyncState.localOnly),
          syncError: $checkedConvert('syncError', (v) => v as String?),
          lastSyncedAt: $checkedConvert('lastSyncedAt',
              (v) => v == null ? null : DateTime.parse(v as String)),
          dateValidationIngenieur:
              $checkedConvert('dateValidationIngenieur', (v) => v as String?),
          validationIngenieurName:
              $checkedConvert('validationIngenieurName', (v) => v as String?),
          dateReponseDirecteur:
              $checkedConvert('dateReponseDirecteur', (v) => v as String?),
          validationDirecteurName:
              $checkedConvert('validationDirecteurName', (v) => v as String?),
          commentairesDirecteur:
              $checkedConvert('commentairesDirecteur', (v) => v as String?),
          checklistDirecteur: $checkedConvert(
              'checklistDirecteur',
              (v) =>
                  (v as List<dynamic>?)
                      ?.map((e) =>
                          ChecklistAnswer.fromJson(e as Map<String, dynamic>))
                      .toList() ??
                  const <ChecklistAnswer>[]),
          recevabiliteCode:
              $checkedConvert('recevabiliteCode', (v) => v as String?),
          createKnownIds: $checkedConvert(
              'createKnownIds',
              (v) => (v as List<dynamic>?)
                  ?.map((e) => (e as num).toInt())
                  .toList()),
          createAsNewVersion:
              $checkedConvert('createAsNewVersion', (v) => v as bool? ?? false),
          numeroLocal: $checkedConvert('numeroLocal', (v) => v as String?),
          urgenceRef: $checkedConvert('urgenceRef', (v) => v as String?),
          validationPending:
              $checkedConvert('validationPending', (v) => v as bool? ?? false),
        );
        return val;
      },
    );

Map<String, dynamic> _$VisiteDraftToJson(_VisiteDraft instance) =>
    <String, dynamic>{
      'localId': instance.localId,
      'context': instance.context.toJson(),
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'numeroVisite': instance.numeroVisite,
      'header': instance.header.toJson(),
      'presences': instance.presences.map((e) => e.toJson()).toList(),
      'blocs': instance.blocs.map((e) => e.toJson()).toList(),
      'checklist': instance.checklist.map((e) => e.toJson()).toList(),
      'photo1': instance.photo1.toJson(),
      'photo2': instance.photo2.toJson(),
      'serverId': instance.serverId,
      'encryptId': instance.encryptId,
      'status': _$VisiteStatusEnumMap[instance.status]!,
      'syncState': _$VisiteSyncStateEnumMap[instance.syncState]!,
      'syncError': instance.syncError,
      'lastSyncedAt': instance.lastSyncedAt?.toIso8601String(),
      'dateValidationIngenieur': instance.dateValidationIngenieur,
      'validationIngenieurName': instance.validationIngenieurName,
      'dateReponseDirecteur': instance.dateReponseDirecteur,
      'validationDirecteurName': instance.validationDirecteurName,
      'commentairesDirecteur': instance.commentairesDirecteur,
      'checklistDirecteur':
          instance.checklistDirecteur.map((e) => e.toJson()).toList(),
      'recevabiliteCode': instance.recevabiliteCode,
      'createKnownIds': instance.createKnownIds,
      'createAsNewVersion': instance.createAsNewVersion,
      'numeroLocal': instance.numeroLocal,
      'urgenceRef': instance.urgenceRef,
      'validationPending': instance.validationPending,
    };

const _$VisiteStatusEnumMap = {
  VisiteStatus.brouillon: 'brouillon',
  VisiteStatus.aValider: 'aValider',
  VisiteStatus.approuvee: 'approuvee',
  VisiteStatus.rejetee: 'rejetee',
};

const _$VisiteSyncStateEnumMap = {
  VisiteSyncState.localOnly: 'localOnly',
  VisiteSyncState.pending: 'pending',
  VisiteSyncState.uploading: 'uploading',
  VisiteSyncState.synced: 'synced',
  VisiteSyncState.failed: 'failed',
};
