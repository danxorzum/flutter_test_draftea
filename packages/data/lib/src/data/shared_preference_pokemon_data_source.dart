// Time to Draftea test small so:
// ignore_for_file: avoid_catches_without_on_clauses

import 'dart:convert';

import 'package:domain/domain.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// {@template shared_preference_pokemon_data_source}
/// Cache data source for Pokemon using SharedPreferences.
/// {@endtemplate}
final class SharedPreferencePokemonDataSource {
  /// {@macro shared_preference_pokemon_data_source}
  SharedPreferencePokemonDataSource({
    required SharedPreferencesWithCache sharedPreferences,
  }) : _sp = sharedPreferences;

  final SharedPreferencesWithCache _sp;

  String _pokemonsKey(int page) => 'pokemons:$page';
  String _paginatorKey(int page) => 'paginator:$page';
  String _pokemonKey(String id) => 'pokemon:$id';

  /// Gets cached pokemons list with paginator for a specific [page].
  /// Returns null if cache doesn't exist or is invalid.
  Future<({Paginator paginator, List<Pokemon> pokemons})?> getPokemons(
    int page,
  ) async {
    try {
      final pokemonsJson = _sp.getString(_pokemonsKey(page));
      final paginatorJson = _sp.getString(_paginatorKey(page));

      if (pokemonsJson == null || paginatorJson == null) {
        return null;
      }

      final decodedPokemons = json.decode(pokemonsJson) as List<dynamic>;
      final decodedPaginator =
          json.decode(paginatorJson) as Map<String, dynamic>;

      return (
        pokemons: decodedPokemons
            .map((e) => Pokemon.fromJson(e as Map<String, dynamic>))
            .toList(),
        paginator: Paginator.fromJson(decodedPaginator),
      );
    } catch (e) {
      return null;
    }
  }

  /// Saves pokemons list with paginator to cache for a specific page.
  Future<void> setPokemons({
    required List<Pokemon> pokemons,
    required Paginator paginator,
  }) async {
    try {
      final pokemonsJson = json.encode(
        pokemons.map((e) => e.toJson()).toList(),
      );
      final paginatorJson = json.encode(paginator.toJson());

      await _sp.setString(_pokemonsKey(paginator.page), pokemonsJson);
      await _sp.setString(_paginatorKey(paginator.page), paginatorJson);
    } catch (e) {
      //Prevente propagation of errors
      //if cache fails, the app should continue working
      //handle better cache structure in the future.
    }
  }

  /// Gets a cached pokemon by [id].
  /// Returns null if cache doesn't exist or is invalid.
  Future<PokemonDetailed?> getPokemonById(String id) async {
    try {
      final pokemonJson = _sp.getString(_pokemonKey(id));

      if (pokemonJson == null) {
        return null;
      }

      final decoded = json.decode(pokemonJson) as Map<String, dynamic>;
      return PokemonDetailed.fromJson(decoded);
    } catch (e) {
      return null;
    }
  }

  /// Saves a pokemon response to cache.
  Future<void> setPokemon(PokemonDetailed pokemon) async {
    try {
      final pokemonJson = json.encode(pokemon.toJson());
      await _sp.setString(_pokemonKey(pokemon.id), pokemonJson);
    } catch (e) {
      //Prevente propagation of errors
      //if cache fails, the app should continue working
      //handle better cache structure in the future.
    }
  }
}
