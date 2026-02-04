import 'package:freezed_annotation/freezed_annotation.dart';

//i use enum for speed development, but i think it's better consume the api and
//map the values to a sealed class.
/// Pokemon Type Enum.
@JsonEnum()
enum PokemonType {
  /// Normal type.
  normal,

  /// Fighting type.
  fighting,

  /// Flying type.
  flying,

  /// Poison type.
  poison,

  /// Ground type.
  ground,

  /// Rock type.
  rock,

  /// Bug type.
  bug,

  /// Ghost type.
  ghost,

  /// Steel type.
  steel,

  /// Fire type.
  fire,

  /// Water type.
  water,

  /// Grass type.
  grass,

  /// Electric type.
  electric,

  /// Psychic type.
  psychic,

  /// Ice type.
  ice,

  /// Dragon type.
  dragon,

  /// Dark type.
  dark,

  /// Fairy type.
  fairy,

  /// Stellar type.
  stellar,

  /// Unknown type.
  unknown,
}
