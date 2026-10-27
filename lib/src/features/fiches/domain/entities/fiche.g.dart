// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fiche.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FicheContext _$FicheContextFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_FicheContext',
      json,
      ($checkedConvert) {
        final val = _FicheContext(
          affaireCode: $checkedConvert('affaireCode', (v) => v as String),
          affaireTitle: $checkedConvert('affaireTitle', (v) => v as String),
          siteCode: $checkedConvert('siteCode', (v) => v as String),
          siteAddress: $checkedConvert('siteAddress', (v) => v as String),
        );
        return val;
      },
    );

Map<String, dynamic> _$FicheContextToJson(_FicheContext instance) =>
    <String, dynamic>{
      'affaireCode': instance.affaireCode,
      'affaireTitle': instance.affaireTitle,
      'siteCode': instance.siteCode,
      'siteAddress': instance.siteAddress,
    };

_EmergencyInfo _$EmergencyInfoFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_EmergencyInfo',
      json,
      ($checkedConvert) {
        final val = _EmergencyInfo(
          locationDescription:
              $checkedConvert('locationDescription', (v) => v as String),
          reason: $checkedConvert('reason', (v) => v as String),
          latitude: $checkedConvert('latitude', (v) => (v as num?)?.toDouble()),
          longitude:
              $checkedConvert('longitude', (v) => (v as num?)?.toDouble()),
        );
        return val;
      },
    );

Map<String, dynamic> _$EmergencyInfoToJson(_EmergencyInfo instance) =>
    <String, dynamic>{
      'locationDescription': instance.locationDescription,
      'reason': instance.reason,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
    };

_FichePhoto _$FichePhotoFromJson(Map<String, dynamic> json) => $checkedCreate(
      '_FichePhoto',
      json,
      ($checkedConvert) {
        final val = _FichePhoto(
          id: $checkedConvert('id', (v) => v as String),
          createdAt:
              $checkedConvert('createdAt', (v) => DateTime.parse(v as String)),
          caption: $checkedConvert('caption', (v) => v as String? ?? ''),
        );
        return val;
      },
    );

Map<String, dynamic> _$FichePhotoToJson(_FichePhoto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'createdAt': instance.createdAt.toIso8601String(),
      'caption': instance.caption,
    };

_SignaturePoint _$SignaturePointFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_SignaturePoint',
      json,
      ($checkedConvert) {
        final val = _SignaturePoint(
          $checkedConvert('x', (v) => (v as num).toDouble()),
          $checkedConvert('y', (v) => (v as num).toDouble()),
        );
        return val;
      },
    );

Map<String, dynamic> _$SignaturePointToJson(_SignaturePoint instance) =>
    <String, dynamic>{
      'x': instance.x,
      'y': instance.y,
    };

_SignatureData _$SignatureDataFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_SignatureData',
      json,
      ($checkedConvert) {
        final val = _SignatureData(
          strokes: $checkedConvert(
              'strokes',
              (v) => (v as List<dynamic>)
                  .map((e) => (e as List<dynamic>)
                      .map((e) =>
                          SignaturePoint.fromJson(e as Map<String, dynamic>))
                      .toList())
                  .toList()),
          signerName: $checkedConvert('signerName', (v) => v as String),
          signedAt:
              $checkedConvert('signedAt', (v) => DateTime.parse(v as String)),
        );
        return val;
      },
    );

Map<String, dynamic> _$SignatureDataToJson(_SignatureData instance) =>
    <String, dynamic>{
      'strokes': instance.strokes
          .map((e) => e.map((e) => e.toJson()).toList())
          .toList(),
      'signerName': instance.signerName,
      'signedAt': instance.signedAt.toIso8601String(),
    };
