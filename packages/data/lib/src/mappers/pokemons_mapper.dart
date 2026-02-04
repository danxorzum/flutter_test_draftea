import 'package:data/src/models/pokemons_response.dart';
import 'package:domain/domain.dart';

/// Mapper for the Pokemons list and pagination.
abstract final class PokemonsMapper {
  static const String _frontDefaultImageUrl =
      'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/{id}.png';

  /// Converts a list of results to Pokemon entities.
  static List<Pokemon> pokemonsResponseToEntity(
    PokemonsResponse response,
  ) {
    final pokemons = response.results.map((e) {
      final id = e.url.split('/').where((e) => e.isNotEmpty).last;
      return Pokemon(
        id: id,
        name: e.name,
        imageUrl: _frontDefaultImageUrl.replaceAll('{id}', id),
      );
    }).toList();
    return pokemons;
  }

  /// Converts the full response to both pokemons and paginator.
  /// This method should be used when you need to cache both data and
  /// pagination.
  static ({List<Pokemon> pokemons, Paginator paginator})
  pokemonsResponseToEntityWithPaginator(
    PokemonsResponse response,
    Paginator paginator,
  ) {
    final pokemons = pokemonsResponseToEntity(response);
    final newPaginator = paginator.copyWith(totalItems: response.count);
    return (pokemons: pokemons, paginator: newPaginator);
  }
}
