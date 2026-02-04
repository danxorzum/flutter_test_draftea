import 'package:data/src/data/dio_pokemon_data_source.dart';
import 'package:data/src/mappers/pokemon_mapper.dart';
import 'package:data/src/mappers/pokemons_mapper.dart';
import 'package:domain/domain.dart';

/// {@template dio_pokemon_repository}
/// Pokemon repository implementation using Dio.
/// {@endtemplate}
final class DioPokemonsRepository implements PokemonsRepository {
  /// {@macro dio_pokemon_repository}
  DioPokemonsRepository(this._dataSource);

  final DioPokemonDataSource _dataSource;

  @override
  AsyncResult<PokemonDetailed, GetPokemonRepositoryError> getPokemonById({
    required String id,
  }) async {
    final result = await _dataSource.getPokemonById(id);
    return result.fold(
      onSuccess: (res) => Success(PokemonMapper.pokemonResponseToEntity(res)),
      onError: (e) => Failure(switch (e) {
        404 => const PokemonIdNotFound(),
        _ => const RepoCannotGetPokemon(),
      }),
    );
  }

  @override
  AsyncResult<
    ({Paginator paginator, List<Pokemon> pokemons}),
    GetPokemonsRepositoryError
  >
  getPokemons({Paginator? paginator}) async {
    final fixedPaginator = paginator ?? const Paginator(totalItems: 0);
    final result = await _dataSource.getPokemons(
      offset: fixedPaginator.offset,
      limit: fixedPaginator.limit,
    );
    return result.fold(
      onSuccess: (res) => Success(
        PokemonsMapper.pokemonsResponseToEntityWithPaginator(
          res,
          fixedPaginator,
        ),
      ),
      onError: (e) => const Failure(RepoCannotGetPokemons()),
    );
  }
}
