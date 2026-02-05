import 'dart:async';
import 'package:data/src/data/shared_preference_pokemon_data_source.dart';
import 'package:domain/domain.dart';

/// {@template cache_pokemons_proxy_repository}
/// Pokemon cache proxy repository.
/// {@endtemplate}
final class CachePokemonsProxyRepository implements PokemonsRepository {
  /// {@macro cache_pokemons_proxy_repository}
  CachePokemonsProxyRepository({
    required PokemonsRepository repository,
    required SharedPreferencePokemonDataSource cacheDataSource,
  }) : _repository = repository,
       _cacheDataSource = cacheDataSource;

  final PokemonsRepository _repository;
  final SharedPreferencePokemonDataSource _cacheDataSource;

  // ... (imports remain the same)

  @override
  AsyncResult<PokemonDetailed, GetPokemonRepositoryError> getPokemonById({
    required String id,
  }) async {
    final result = await _repository.getPokemonById(id: id);
    if (result case Success(value: final pokemon)) {
      unawaited(_cacheDataSource.setPokemon(pokemon));
      return result;
    }

    final cacheResult = await _cacheDataSource.getPokemonById(id);
    if (cacheResult != null) {
      return Success(cacheResult);
    }

    return result;
  }

  @override
  AsyncResult<
    ({Paginator paginator, List<Pokemon> pokemons}),
    GetPokemonsRepositoryError
  >
  getPokemons({Paginator? paginator}) async {
    final result = await _repository.getPokemons(paginator: paginator);
    if (result case Success(value: final data)) {
      unawaited(
        _cacheDataSource.setPokemons(
          pokemons: data.pokemons,
          paginator: data.paginator,
        ),
      );
      return result;
    }

    final cacheResult = await _cacheDataSource.getPokemons(
      paginator?.page ?? 0,
    );
    if (cacheResult != null) {
      return Success(cacheResult);
    }

    return result;
  }
}
