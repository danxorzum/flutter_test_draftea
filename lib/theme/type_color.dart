import 'package:domain/domain.dart';
import 'package:flutter/widgets.dart';

const _typeColors = <PokemonType, Color>{
  PokemonType.normal: Color(0xFFA8A878),
  PokemonType.fighting: Color(0xFFC03028),
  PokemonType.flying: Color(0xFFA890F0),
  PokemonType.poison: Color(0xFFA040A0),
  PokemonType.ground: Color(0xFFE0C068),
  PokemonType.rock: Color(0xFFB8A038),
  PokemonType.bug: Color(0xFFA8B820),
  PokemonType.ghost: Color(0xFF705898),
  PokemonType.steel: Color(0xFFB8B8D0),
  PokemonType.fire: Color(0xFFF08030),
  PokemonType.water: Color(0xFF6890F0),
  PokemonType.grass: Color(0xFF78C850),
  PokemonType.electric: Color(0xFFF8D030),
  PokemonType.psychic: Color(0xFFF85888),
  PokemonType.ice: Color(0xFF98D8D8),
  PokemonType.dragon: Color(0xFF7038F8),
  PokemonType.dark: Color(0xFF705848),
  PokemonType.fairy: Color(0xFFEE99AC),
  PokemonType.stellar: Color(0xFF7CC7B2),
  PokemonType.unknown: Color(0xFF68A090),
};

Color getColorByType(PokemonType type) {
  return _typeColors[type]!;
}
