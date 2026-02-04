// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Pokemon _$PokemonFromJson(Map<String, dynamic> json) => _Pokemon(
  name: json['name'] as String,
  id: json['id'] as String,
  imageUrl: json['imageUrl'] as String,
);

Map<String, dynamic> _$PokemonToJson(_Pokemon instance) => <String, dynamic>{
  'name': instance.name,
  'id': instance.id,
  'imageUrl': instance.imageUrl,
};
