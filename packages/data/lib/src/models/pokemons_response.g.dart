// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemons_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PokemonsResponse _$PokemonsResponseFromJson(Map json) =>
    $checkedCreate('PokemonsResponse', json, ($checkedConvert) {
      final val = PokemonsResponse(
        count: $checkedConvert('count', (v) => (v as num).toInt()),
        next: $checkedConvert('next', (v) => v as String),
        previous: $checkedConvert('previous', (v) => v),
        results: $checkedConvert(
          'results',
          (v) => (v as List<dynamic>)
              .map((e) => Result.fromJson(Map<String, dynamic>.from(e as Map)))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$PokemonsResponseToJson(PokemonsResponse instance) =>
    <String, dynamic>{
      'count': instance.count,
      'next': instance.next,
      'previous': instance.previous,
      'results': instance.results.map((e) => e.toJson()).toList(),
    };

Result _$ResultFromJson(Map json) =>
    $checkedCreate('Result', json, ($checkedConvert) {
      final val = Result(
        name: $checkedConvert('name', (v) => v as String),
        url: $checkedConvert('url', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$ResultToJson(Result instance) => <String, dynamic>{
  'name': instance.name,
  'url': instance.url,
};
