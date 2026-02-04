import 'package:data/src/data/dio_pokemon_data_source.dart';
import 'package:data/src/models/models.dart';
import 'package:dio/dio.dart';
import 'package:domain/domain.dart' hide Result;
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockDio extends Mock implements Dio {}

typedef _GetPokemonsCase = ({
  String testName,
  void Function() setup,
  void Function() verify,
  PokemonsResponse? expectedSuccess,
  DioException? expectedFailure,
});

typedef _GetPokemonCase = ({
  String testName,
  void Function() setup,
  void Function() verify,
  String input,
  DetailedPokemonResponse? expectedSuccess,
  int? expectedFailure,
});

void main() {
  late MockDio dio;
  late DioPokemonDataSource dataSource;

  setUp(() {
    dio = MockDio();
    dataSource = DioPokemonDataSource(dio: dio);
  });

  group('DioPokemonDataSource', () {
    group('getPokemons', () {
      final tResponse = {
        'count': 1,
        'next': 'next',
        'previous': null,
        'results': [
          {'name': 'bulbasaur', 'url': 'https://pokeapi.co/api/v2/pokemon/1/'},
        ],
      };

      final tPokemonsResponse = PokemonsResponse.fromJson(tResponse);
      final tException = DioException(
        requestOptions: RequestOptions(),
        error: 'Error',
      );

      final cases = <_GetPokemonsCase>[
        (
          testName:
              'returns Success with PokemonsResponse when call is successful',
          setup: () {
            when(
              () => dio.get<Map<String, dynamic>>(
                any(),
                queryParameters: any(named: 'queryParameters'),
              ),
            ).thenAnswer(
              (_) async => Response(
                data: tResponse,
                statusCode: 200,
                requestOptions: RequestOptions(),
              ),
            );
          },
          verify: () {
            verify(
              () => dio.get<Map<String, dynamic>>(
                any(),
                queryParameters: any(named: 'queryParameters'),
              ),
            ).called(1);
          },
          expectedSuccess: tPokemonsResponse,
          expectedFailure: null,
        ),
        (
          testName: 'returns Failure when DioException occurs',
          setup: () {
            when(
              () => dio.get<Map<String, dynamic>>(
                any(),
                queryParameters: any(named: 'queryParameters'),
              ),
            ).thenThrow(tException);
          },
          verify: () {
            verify(
              () => dio.get<Map<String, dynamic>>(
                any(),
                queryParameters: any(named: 'queryParameters'),
              ),
            ).called(1);
          },
          expectedSuccess: null,
          expectedFailure: tException,
        ),
      ];

      for (final tc in cases) {
        final (:testName, :setup, :verify, :expectedSuccess, :expectedFailure) =
            tc;
        test(testName, () async {
          // arrange
          setup();

          // act
          final result = await dataSource.getPokemons(offset: 0, limit: 20);

          // assert
          if (expectedSuccess != null) {
            expect(result, isA<Success<PokemonsResponse, DioException>>());
            final success = result as Success<PokemonsResponse, DioException>;
            expect(success.value.count, equals(expectedSuccess.count));
          } else {
            expect(result, isA<Failure<PokemonsResponse, DioException>>());
            final failure = result as Failure<PokemonsResponse, DioException>;
            expect(failure.value, equals(expectedFailure));
          }
          verify();
        });
      }
    });

    group('getPokemon', () {
      final tDetailedResponseJson = {
        'id': 1,
        'name': 'bulbasaur',
        'base_experience': 64,
        'height': 7,
        'is_default': true,
        'order': 1,
        'weight': 69,
        'abilities': <Map<String, dynamic>>[],
        'forms': <Map<String, dynamic>>[],
        'game_indices': <Map<String, dynamic>>[],
        'held_items': <Map<String, dynamic>>[],
        'location_area_encounters': 'encounters_url',
        'moves': <Map<String, dynamic>>[],
        'past_abilities': <Map<String, dynamic>>[],
        'past_stats': <Map<String, dynamic>>[],
        'past_types': <Map<String, dynamic>>[],
        'species': {'name': 'bulbasaur', 'url': 'url'},
        'sprites': {
          'back_default': 'back_default',
          'back_female': null,
          'back_shiny': 'back_shiny',
          'back_shiny_female': null,
          'front_default': 'front_default',
          'front_female': null,
          'front_shiny': 'front_shiny',
          'front_shiny_female': null,
        },
        'stats': <Map<String, dynamic>>[],
        'types': <Map<String, dynamic>>[],
        'cries': {'latest': 'latest', 'legacy': 'legacy'},
      };

      final tDetailedPokemonResponse = DetailedPokemonResponse.fromJson(
        tDetailedResponseJson,
      );
      final tException = DioException(
        requestOptions: RequestOptions(),
        error: 'Error',
      );

      final cases = <_GetPokemonCase>[
        (
          testName:
              'returns Success with DetailedPokemonResponse when call is successful',
          setup: () {
            when(
              () => dio.get<Map<String, dynamic>>(any()),
            ).thenAnswer(
              (_) async => Response(
                data: tDetailedResponseJson,
                statusCode: 200,
                requestOptions: RequestOptions(),
              ),
            );
          },
          verify: () {
            verify(() => dio.get<Map<String, dynamic>>(any())).called(1);
          },
          input: '1',
          expectedSuccess: tDetailedPokemonResponse,
          expectedFailure: null,
        ),
        (
          testName: 'returns Failure when DioException occurs',
          setup: () {
            when(
              () => dio.get<Map<String, dynamic>>(any()),
            ).thenThrow(tException);
          },
          verify: () {
            verify(() => dio.get<Map<String, dynamic>>(any())).called(1);
          },
          input: '1',
          expectedSuccess: null,
          expectedFailure: 500,
        ),
      ];

      for (final tc in cases) {
        final (
          :testName,
          :setup,
          :verify,
          :input,
          :expectedSuccess,
          :expectedFailure,
        ) = tc;
        test(testName, () async {
          // arrange
          setup();

          // act
          final result = await dataSource.getPokemonById(input);

          // assert
          if (expectedSuccess != null) {
            expect(
              result,
              isA<Success<DetailedPokemonResponse, int>>(),
            );
            final success = result as Success<DetailedPokemonResponse, int>;
            expect(success.value.id, equals(expectedSuccess.id));
          } else {
            expect(
              result,
              isA<Failure<DetailedPokemonResponse, int>>(),
            );
            final failure = result as Failure<DetailedPokemonResponse, int>;
            expect(failure.value, equals(expectedFailure));
          }
          verify();
        });
      }
    });
  });
}
