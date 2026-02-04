import 'package:domain/src/core/core.dart';
import 'package:domain/src/entities/entities.dart';
import 'package:domain/src/repositories/repositories.dart';
import 'package:domain/src/value_objects/value_objects.dart';

/// {@template get_pokemons}
/// Get pokemons use case.
/// {@endtemplate}
final class GetPokemons {
  /// {@macro get_pokemons}
  GetPokemons(this._repository);

  final PokemonsRepository _repository;

  /// Get pokemons.
  ///
  /// Returns a list of pokemons with pagination information.
  AsyncResult<
    ({List<Pokemon> pokemons, Paginator paginator}),
    GetPokemonsFailure
  >
  call({
    Paginator? paginator,
  }) async {
    final result = await _repository.getPokemons(paginator: paginator);

    return result.fold(
      onSuccess: (data) =>
          Success((pokemons: data.pokemons, paginator: data.paginator.next)),
      onError: (failure) => switch (failure) {
        RepoCannotGetPokemons() => const Failure(CannotGetPokemons()),
      },
    );
  }
}

/// Get pokemons failures.
sealed class GetPokemonsFailure {
  const GetPokemonsFailure();
}

/// {@template cannot_get_pokemons}
/// Cannot get pokemons failure.
/// {@endtemplate}
final class CannotGetPokemons extends GetPokemonsFailure {
  /// {@macro cannot_get_pokemons}
  const CannotGetPokemons();
}
