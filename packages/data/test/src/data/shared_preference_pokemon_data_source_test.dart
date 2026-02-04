import 'dart:convert';

import 'package:data/src/data/shared_preference_pokemon_data_source.dart';
import 'package:domain/domain.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MockSharedPreferencesWithCache extends Mock
    implements SharedPreferencesWithCache {}

typedef _GetPokemonsCase = ({
  String testName,
  void Function() setup,
  void Function() verify,
  int input,
  ({Paginator paginator, List<Pokemon> pokemons})? expectedResult,
});

typedef _SetPokemonsCase = ({
  String testName,
  void Function() setup,
  void Function() verify,
  List<Pokemon> pokemons,
  Paginator paginator,
});

typedef _GetPokemonCase = ({
  String testName,
  void Function() setup,
  void Function() verify,
  String input,
  PokemonDetailed? expectedResult,
});

typedef _SetPokemonCase = ({
  String testName,
  void Function() setup,
  void Function() verify,
  PokemonDetailed pokemon,
});

void main() {
  late MockSharedPreferencesWithCache sp;
  late SharedPreferencePokemonDataSource dataSource;

  setUp(() {
    sp = MockSharedPreferencesWithCache();
    dataSource = SharedPreferencePokemonDataSource(sharedPreferences: sp);
  });

  group('SharedPreferencePokemonDataSource', () {
    const tPaginator = Paginator(limit: 10, totalItems: 100);
    const tPokemon = Pokemon(id: '1', name: 'bulbasaur', imageUrl: 'url');
    final tPokemons = [tPokemon];
    const tPokemonDetailed = PokemonDetailed(
      id: '1',
      name: 'bulbasaur',
      height: 7,
      weight: 69,
      types: [],
      imagesUrls: [],
    );

    group('getPokemons', () {
      final cases = <_GetPokemonsCase>[
        (
          testName: 'returns null when cache is missing',
          setup: () {
            when(() => sp.getString(any())).thenReturn(null);
          },
          verify: () {
            verify(() => sp.getString(any())).called(greaterThan(0));
          },
          input: 1,
          expectedResult: null,
        ),
        (
          testName: 'returns data when cache is valid',
          setup: () {
            final pokemonsJson = jsonEncode([tPokemon.toJson()]);
            final paginatorJson = jsonEncode(tPaginator.toJson());
            when(() => sp.getString('pokemons:1')).thenReturn(pokemonsJson);
            when(() => sp.getString('paginator:1')).thenReturn(paginatorJson);
          },
          verify: () {
            verify(() => sp.getString('pokemons:1')).called(1);
            verify(() => sp.getString('paginator:1')).called(1);
          },
          input: 1,
          expectedResult: (pokemons: tPokemons, paginator: tPaginator),
        ),
        (
          testName: 'returns null when json decoding fails',
          setup: () {
            when(() => sp.getString(any())).thenReturn('invalid_json');
          },
          verify: () {
            verify(() => sp.getString(any())).called(greaterThan(0));
          },
          input: 1,
          expectedResult: null,
        ),
      ];

      for (final tc in cases) {
        final (:testName, :setup, :verify, :input, :expectedResult) = tc;
        test(testName, () async {
          // arrange
          setup();

          // act
          final result = await dataSource.getPokemons(input);

          // assert
          if (expectedResult == null) {
            expect(result, isNull);
          } else {
            expect(result, isNotNull);
            expect(
              result!.pokemons.first.id,
              equals(expectedResult.pokemons.first.id),
            );
            expect(
              result.paginator.totalItems,
              equals(expectedResult.paginator.totalItems),
            );
          }
          verify();
        });
      }
    });

    group('setPokemons', () {
      final cases = <_SetPokemonsCase>[
        (
          testName: 'saves pokemons and paginator to cache',
          setup: () {
            when(() => sp.setString(any(), any())).thenAnswer((_) async {});
          },
          verify: () {
            verify(() => sp.setString('pokemons:1', any())).called(1);
            verify(() => sp.setString('paginator:1', any())).called(1);
          },
          pokemons: tPokemons,
          paginator: tPaginator,
        ),
        (
          testName: 'handles exceptions gracefully',
          setup: () {
            when(() => sp.setString(any(), any())).thenThrow(Exception());
          },
          verify: () {
            verify(() => sp.setString(any(), any())).called(greaterThan(0));
          },
          pokemons: tPokemons,
          paginator: tPaginator,
        ),
      ];

      for (final tc in cases) {
        final (:testName, :setup, :verify, :pokemons, :paginator) = tc;
        test(testName, () async {
          // arrange
          setup();

          // act
          await dataSource.setPokemons(
            pokemons: pokemons,
            paginator: paginator,
          );

          // assert
          verify();
        });
      }
    });

    group('getPokemon', () {
      final cases = <_GetPokemonCase>[
        (
          testName: 'returns null when cache is missing',
          setup: () {
            when(() => sp.getString(any())).thenReturn(null);
          },
          verify: () {
            verify(() => sp.getString('pokemon:1')).called(1);
          },
          input: '1',
          expectedResult: null,
        ),
        (
          testName: 'returns pokemon when cache is valid',
          setup: () {
            final pokemonJson = jsonEncode(tPokemonDetailed.toJson());
            when(() => sp.getString('pokemon:1')).thenReturn(pokemonJson);
          },
          verify: () {
            verify(() => sp.getString('pokemon:1')).called(1);
          },
          input: '1',
          expectedResult: tPokemonDetailed,
        ),
        (
          testName: 'returns null when json decoding fails',
          setup: () {
            when(() => sp.getString(any())).thenReturn('invalid_json');
          },
          verify: () {
            verify(() => sp.getString('pokemon:1')).called(1);
          },
          input: '1',
          expectedResult: null,
        ),
      ];

      for (final tc in cases) {
        final (:testName, :setup, :verify, :input, :expectedResult) = tc;
        test(testName, () async {
          // arrange
          setup();

          // act
          final result = await dataSource.getPokemonById(input);

          // assert
          if (expectedResult == null) {
            expect(result, isNull);
          } else {
            expect(result, isNotNull);
            expect(result!.id, equals(expectedResult.id));
          }
          verify();
        });
      }
    });

    group('setPokemon', () {
      final cases = <_SetPokemonCase>[
        (
          testName: 'saves pokemon to cache',
          setup: () {
            when(() => sp.setString(any(), any())).thenAnswer((_) async {});
          },
          verify: () {
            verify(() => sp.setString('pokemon:1', any())).called(1);
          },
          pokemon: tPokemonDetailed,
        ),
        (
          testName: 'handles exceptions gracefully',
          setup: () {
            when(() => sp.setString(any(), any())).thenThrow(Exception());
          },
          verify: () {
            verify(() => sp.setString('pokemon:1', any())).called(1);
          },
          pokemon: tPokemonDetailed,
        ),
      ];

      for (final tc in cases) {
        final (:testName, :setup, :verify, :pokemon) = tc;
        test(testName, () async {
          // arrange
          setup();

          // act
          await dataSource.setPokemon(pokemon);

          // assert
          verify();
        });
      }
    });
  });
}
