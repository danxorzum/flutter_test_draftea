import 'package:domain/src/core/core.dart';
import 'package:domain/src/entities/entities.dart';
import 'package:domain/src/repositories/repositories.dart';

/// {@template get_pokemon}
/// Get pokemon use case.
/// {@endtemplate}
final class GetPokemon {
  /// {@macro get_pokemon}
  GetPokemon(this._repository);

  final PokemonsRepository _repository;

  /// Get pokemon by id.
  AsyncResult<PokemonDetailed, GetPokemonFailure> byId(String pokemonId) async {
    final result = await _repository.getPokemonById(id: pokemonId);

    return result.fold(
      onSuccess: Success.new,
      onError: (failure) => switch (failure) {
        PokemonIdNotFound() => const Failure(PokemonNotFound()),
        RepoCannotGetPokemon() => const Failure(CannotGetPokemon()),
      },
    );
  }
}

/// Get pokemon failures.
sealed class GetPokemonFailure {
  const GetPokemonFailure();
}

/// {@template pokemon_not_found}
/// Pokemon not found failure.
/// {@endtemplate}
final class PokemonNotFound extends GetPokemonFailure {
  /// {@macro pokemon_not_found}
  const PokemonNotFound();
}

/// {@template cannot_get_pokemon}
/// Cannot get pokemon failure.
/// {@endtemplate}
final class CannotGetPokemon extends GetPokemonFailure {
  /// {@macro cannot_get_pokemon}
  const CannotGetPokemon();
}
