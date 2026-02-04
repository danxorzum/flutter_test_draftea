import 'package:data/src/models/detailed_pokemon_response.dart';
import 'package:domain/domain.dart';

/// Mapper for the Pokemon entity.
abstract final class PokemonMapper {
  /// Converts a PokemonResponse to a Pokemon entity.
  static PokemonDetailed pokemonResponseToEntity(
    DetailedPokemonResponse response,
  ) {
    final sprites = response.sprites;

    final types = response.types.map((e) {
      final typeName = e.type.name.toLowerCase();
      return PokemonType.values.firstWhere(
        (type) => type.name == typeName,
        orElse: () => PokemonType.unknown,
      );
    }).toList();

    return PokemonDetailed(
      id: response.id.toString(),
      name: response.name,
      height: response.height,
      weight: response.weight,
      types: types,
      imagesUrls: [
        sprites.frontDefault,
        sprites.backDefault,
        sprites.frontFemale,
        sprites.backFemale,
        sprites.frontShiny,
        sprites.backShiny,
        sprites.frontShinyFemale,
        sprites.backShinyFemale,
      ].whereType<String>().toList(),
    );
  }
}
