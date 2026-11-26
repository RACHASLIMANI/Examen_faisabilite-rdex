// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'affaire.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Affaire _$AffaireFromJson(Map<String, dynamic> json) => $checkedCreate(
      '_Affaire',
      json,
      ($checkedConvert) {
        final val = _Affaire(
          code: $checkedConvert('code', (v) => v as String),
          title: $checkedConvert('title', (v) => v as String),
          agency: $checkedConvert('agency', (v) => v as String),
          region: $checkedConvert('region', (v) => v as String),
          year: $checkedConvert('year', (v) => (v as num).toInt()),
          sites: $checkedConvert(
              'sites',
              (v) => (v as List<dynamic>)
                  .map((e) => Site.fromJson(e as Map<String, dynamic>))
                  .toList()),
          clientName: $checkedConvert('clientName', (v) => v as String?),
          operationTitle:
              $checkedConvert('operationTitle', (v) => v as String?),
        );
        return val;
      },
    );

Map<String, dynamic> _$AffaireToJson(_Affaire instance) => <String, dynamic>{
      'code': instance.code,
      'title': instance.title,
      'agency': instance.agency,
      'region': instance.region,
      'year': instance.year,
      'sites': instance.sites.map((e) => e.toJson()).toList(),
      'clientName': instance.clientName,
      'operationTitle': instance.operationTitle,
    };

_Site _$SiteFromJson(Map<String, dynamic> json) => $checkedCreate(
      '_Site',
      json,
      ($checkedConvert) {
        final val = _Site(
          code: $checkedConvert('code', (v) => v as String),
          affaireCode: $checkedConvert('affaireCode', (v) => v as String),
          address: $checkedConvert('address', (v) => v as String),
          latitude: $checkedConvert('latitude', (v) => (v as num?)?.toDouble()),
          longitude:
              $checkedConvert('longitude', (v) => (v as num?)?.toDouble()),
        );
        return val;
      },
    );

Map<String, dynamic> _$SiteToJson(_Site instance) => <String, dynamic>{
      'code': instance.code,
      'affaireCode': instance.affaireCode,
      'address': instance.address,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
    };
