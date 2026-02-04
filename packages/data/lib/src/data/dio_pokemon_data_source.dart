import 'package:data/src/models/models.dart';
import 'package:dio/dio.dart';
import 'package:domain/domain.dart';

/// {@template dio_pokemon_data_source}
/// Data source for the Pokemon entity.
/// {@endtemplate}
final class DioPokemonDataSource {
  /// {@macro dio_pokemon_data_source}
  DioPokemonDataSource({required Dio dio}) : _dio = dio;
  static const _baseUrl = 'https://pokeapi.co/api/v2/pokemon';

  final Dio _dio;

  /// Gets a list of pokemons from the API.
  AsyncResult<PokemonsResponse, DioException> getPokemons({
    required int offset,
    required int limit,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        _baseUrl,
        queryParameters: {
          'offset': offset,
          'limit': limit,
        },
      );
      final pokemonsResponse = PokemonsResponse.fromJson(response.data!);
      return Success(pokemonsResponse);
    } on DioException catch (e) {
      return Failure(e);
    }
  }

  /// Gets a single pokemon by [id] from the API.
  AsyncResult<DetailedPokemonResponse, int> getPokemonById(
    String id,
  ) async {
    final url = '$_baseUrl/$id';
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        url,
      );
      final pokemonResponse = DetailedPokemonResponse.fromJson(response.data!);
      return Success(pokemonResponse);
    } on DioException catch (e) {
      return Failure(e.response?.statusCode ?? 500);
    }
  }
}
