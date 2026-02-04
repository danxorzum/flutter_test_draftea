import 'package:data/src/mappers/pokemons_mapper.dart';
import 'package:data/src/models/pokemons_response.dart';
import 'package:domain/domain.dart' hide Result;
import 'package:flutter_test/flutter_test.dart';

typedef _PokemonsResponseToEntityCase = ({
  String testName,
  PokemonsResponse response,
  int expectedLength,
  List<({int id, String name})>? expectedPokemons,
});

typedef _PokemonsResponseToEntityWithPaginatorCase = ({
  String testName,
  PokemonsResponse response,
  int currentPage,
  int limit,
  int expectedPokemonsCount,
  Paginator expectedPaginator,
});

void main() {
  group('PokemonsMapper', () {
    group('pokemonsResponseToEntity', () {
      final cases = <_PokemonsResponseToEntityCase>[
        (
          testName: 'should convert empty results to empty list',
          response: const PokemonsResponse(
            count: 0,
            next: '',
            previous: null,
            results: [],
          ),
          expectedLength: 0,
          expectedPokemons: null,
        ),
        (
          testName: 'should convert single result correctly',
          response: const PokemonsResponse(
            count: 1,
            next: '',
            previous: null,
            results: [
              Result(
                name: 'pikachu',
                url: 'https://pokeapi.co/api/v2/pokemon/25/',
              ),
            ],
          ),
          expectedLength: 1,
          expectedPokemons: [(id: 25, name: 'pikachu')],
        ),
        (
          testName: 'should convert multiple results correctly',
          response: const PokemonsResponse(
            count: 3,
            next: '',
            previous: null,
            results: [
              Result(
                name: 'bulbasaur',
                url: 'https://pokeapi.co/api/v2/pokemon/1/',
              ),
              Result(
                name: 'ivysaur',
                url: 'https://pokeapi.co/api/v2/pokemon/2/',
              ),
              Result(
                name: 'venusaur',
                url: 'https://pokeapi.co/api/v2/pokemon/3/',
              ),
            ],
          ),
          expectedLength: 3,
          expectedPokemons: [
            (id: 1, name: 'bulbasaur'),
            (id: 2, name: 'ivysaur'),
            (id: 3, name: 'venusaur'),
          ],
        ),
        (
          testName: 'should extract id from URL correctly',
          response: const PokemonsResponse(
            count: 1,
            next: '',
            previous: null,
            results: [
              Result(
                name: 'mewtwo',
                url: 'https://pokeapi.co/api/v2/pokemon/150/',
              ),
            ],
          ),
          expectedLength: 1,
          expectedPokemons: [(id: 150, name: 'mewtwo')],
        ),
      ];

      for (final tc in cases) {
        final (:testName, :response, :expectedLength, :expectedPokemons) = tc;
        test(testName, () {
          // act
          final result = PokemonsMapper.pokemonsResponseToEntity(response);

          // assert
          expect(result, isA<List<Pokemon>>());
          expect(result.length, equals(expectedLength));

          if (expectedPokemons != null) {
            for (var i = 0; i < expectedPokemons.length; i++) {
              expect(result[i].id, equals(expectedPokemons[i].id.toString()));
              expect(result[i].name, equals(expectedPokemons[i].name));
              expect(result[i].imageUrl, contains('${expectedPokemons[i].id}'));
            }
          }
        });
      }
    });

    group('pokemonsResponseToEntityWithPaginator', () {
      final cases = <_PokemonsResponseToEntityWithPaginatorCase>[
        (
          testName: 'should create correct record with pokemons and paginator',
          response: const PokemonsResponse(
            count: 1302,
            next: '',
            previous: null,
            results: [
              Result(
                name: 'bulbasaur',
                url: 'https://pokeapi.co/api/v2/pokemon/1/',
              ),
              Result(
                name: 'ivysaur',
                url: 'https://pokeapi.co/api/v2/pokemon/2/',
              ),
            ],
          ),
          currentPage: 1,
          limit: 20,
          expectedPokemonsCount: 2,
          expectedPaginator: const Paginator(
            totalItems: 1302,
          ),
        ),
        (
          testName: 'should use provided currentPage in paginator',
          response: const PokemonsResponse(
            count: 500,
            next: '',
            previous: null,
            results: [],
          ),
          currentPage: 3,
          limit: 50,
          expectedPokemonsCount: 0,
          expectedPaginator: const Paginator(
            page: 3,
            limit: 50,
            totalItems: 500,
          ),
        ),
        (
          testName: 'should use provided limit in paginator',
          response: const PokemonsResponse(
            count: 1000,
            next: '',
            previous: null,
            results: [],
          ),
          currentPage: 1,
          limit: 10,
          expectedPokemonsCount: 0,
          expectedPaginator: const Paginator(
            limit: 10,
            totalItems: 1000,
          ),
        ),
        (
          testName: 'should use totalItems from response count',
          response: const PokemonsResponse(
            count: 999,
            next: '',
            previous: null,
            results: [
              Result(
                name: 'test',
                url: 'https://pokeapi.co/api/v2/pokemon/1/',
              ),
            ],
          ),
          currentPage: 1,
          limit: 10,
          expectedPokemonsCount: 1,
          expectedPaginator: const Paginator(
            limit: 10,
            totalItems: 999,
          ),
        ),
      ];

      for (final tc in cases) {
        final (
          :testName,
          :response,
          :currentPage,
          :limit,
          :expectedPokemonsCount,
          :expectedPaginator,
        ) = tc;
        test(testName, () {
          // act
          final result = PokemonsMapper.pokemonsResponseToEntityWithPaginator(
            response,
            Paginator(page: currentPage, limit: limit, totalItems: 0),
          );

          // assert
          expect(result.pokemons, isA<List<Pokemon>>());
          expect(result.pokemons.length, equals(expectedPokemonsCount));
          expect(result.paginator, isA<Paginator>());
          expect(result.paginator.page, equals(expectedPaginator.page));
          expect(result.paginator.limit, equals(expectedPaginator.limit));
          expect(
            result.paginator.totalItems,
            equals(expectedPaginator.totalItems),
          );
        });
      }
    });
  });
}
