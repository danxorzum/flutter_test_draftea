// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_detailed.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PokemonDetailed _$PokemonDetailedFromJson(Map<String, dynamic> json) =>
    _PokemonDetailed(
      name: json['name'] as String,
      id: json['id'] as String,
      height: (json['height'] as num).toInt(),
      imagesUrls: (json['imagesUrls'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      weight: (json['weight'] as num).toInt(),
      types: (json['types'] as List<dynamic>)
          .map((e) => $enumDecode(_$PokemonTypeEnumMap, e))
          .toList(),
    );

Map<String, dynamic> _$PokemonDetailedToJson(_PokemonDetailed instance) =>
    <String, dynamic>{
      'name': instance.name,
      'id': instance.id,
      'height': instance.height,
      'imagesUrls': instance.imagesUrls,
      'weight': instance.weight,
      'types': instance.types.map((e) => _$PokemonTypeEnumMap[e]!).toList(),
    };

const _$PokemonTypeEnumMap = {
  PokemonType.normal: 'normal',
  PokemonType.fighting: 'fighting',
  PokemonType.flying: 'flying',
  PokemonType.poison: 'poison',
  PokemonType.ground: 'ground',
  PokemonType.rock: 'rock',
  PokemonType.bug: 'bug',
  PokemonType.ghost: 'ghost',
  PokemonType.steel: 'steel',
  PokemonType.fire: 'fire',
  PokemonType.water: 'water',
  PokemonType.grass: 'grass',
  PokemonType.electric: 'electric',
  PokemonType.psychic: 'psychic',
  PokemonType.ice: 'ice',
  PokemonType.dragon: 'dragon',
  PokemonType.dark: 'dark',
  PokemonType.fairy: 'fairy',
  PokemonType.stellar: 'stellar',
  PokemonType.unknown: 'unknown',
};
