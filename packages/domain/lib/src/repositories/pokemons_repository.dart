import 'package:domain/src/core/core.dart';
import 'package:domain/src/entities/entities.dart';

import 'package:domain/src/value_objects/value_objects.dart';

/// GetPokemon failures.
sealed class GetPokemonRepositoryError {
  const GetPokemonRepositoryError();
}

/// {@template pokemon_id_not_found}
/// Could not find pokemon with the given id.
/// {@endtemplate}
final class PokemonIdNotFound extends GetPokemonRepositoryError {
  /// {@macro pokemon_id_not_found}
  const PokemonIdNotFound();
}

/// {@template repo_cannot_get_pokemon}
/// Could not get pokemon from the repository.
/// {@endtemplate}
final class RepoCannotGetPokemon extends GetPokemonRepositoryError {
  /// {@macro repo_cannot_get_pokemon}
  const RepoCannotGetPokemon();
}

/// GetPokemons failures.
sealed class GetPokemonsRepositoryError {
  const GetPokemonsRepositoryError();
}

/// {@template repo_cannot_get_pokemons}
/// Could not get pokemons from the repository.
/// {@endtemplate}
final class RepoCannotGetPokemons extends GetPokemonsRepositoryError {
  /// {@macro repo_cannot_get_pokemons}
  const RepoCannotGetPokemons();
}

/// Pokemons repository interface.
abstract interface class PokemonsRepository {
  /// Get pokemon by id.
  ///
  /// Returns a [Result] with the pokemon if found, or a
  /// [GetPokemonRepositoryError] if not found.
  AsyncResult<PokemonDetailed, GetPokemonRepositoryError> getPokemonById({
    required String id,
  });

  /// Get pokemons.
  ///
  /// Returns a [Result] with the pokemons if found, or a
  /// [GetPokemonsRepositoryError] if not found.
  AsyncResult<
    ({List<Pokemon> pokemons, Paginator paginator}),
    GetPokemonsRepositoryError
  >
  getPokemons({
    Paginator? paginator,
  });
}
