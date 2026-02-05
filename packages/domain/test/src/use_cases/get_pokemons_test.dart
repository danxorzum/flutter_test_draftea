import 'package:domain/src/core/result/result.dart';
import 'package:domain/src/entities/pokemon.dart';
import 'package:domain/src/repositories/pokemons_repository.dart';
import 'package:domain/src/use_cases/get_pokemons.dart';
import 'package:domain/src/value_objects/paginator.dart';
import 'package:mocktail/mocktail.dart';
import 'package:test/test.dart';

class MockPokemonRepository extends Mock implements PokemonsRepository {}

typedef _Case = ({
  String testName,
  void Function() setup,
  void Function() verify,
  Paginator? input,
  ({List<Pokemon> pokemons, Paginator paginator})? expectedResult,
  GetPokemonsFailure? expectedFailure,
});

void main() {
  final pokemonRepository = MockPokemonRepository();

  setUp(() {
    reset(pokemonRepository);
  });

  group('GetPokemons', () {
    const pokemon1 = Pokemon(
      name: 'Pikachu',
      id: '25',
      imageUrl: 'url1',
    );

    const pokemon2 = Pokemon(
      name: 'Raichu',
      id: '26',
      imageUrl: 'url2',
    );

    const paginator = Paginator(
      limit: 10,
      totalItems: 20,
    );

    final cases = <_Case>[
      (
        testName: 'should return pokemons with paginator',
        setup: () {
          when(
            () => pokemonRepository.getPokemons(paginator: paginator),
          ).thenAnswer(
            (invocation) async => const Success(
              (
                pokemons: [pokemon1, pokemon2],
                paginator: paginator,
              ),
            ),
          );
        },
        verify: () {
          verify(
            () => pokemonRepository.getPokemons(paginator: paginator),
          ).called(1);
        },
        input: paginator,
        expectedResult: (
          pokemons: [pokemon1, pokemon2],
          paginator: paginator.next,
        ),
        expectedFailure: null,
      ),
      (
        testName: 'should return pokemons with null paginator',
        setup: () {
          when(pokemonRepository.getPokemons).thenAnswer(
            (invocation) async => const Success(
              (
                pokemons: [pokemon1],
                paginator: paginator,
              ),
            ),
          );
        },
        verify: () {
          verify(
            pokemonRepository.getPokemons,
          ).called(1);
        },
        input: null,
        expectedResult: (
          pokemons: [pokemon1],
          paginator: paginator.next,
        ),
        expectedFailure: null,
      ),
      (
        testName: 'should return CannotGetPokemons',
        setup: () {
          when(
            () => pokemonRepository.getPokemons(paginator: paginator),
          ).thenAnswer(
            (invocation) async => const Failure(RepoCannotGetPokemons()),
          );
        },
        verify: () {
          verify(
            () => pokemonRepository.getPokemons(paginator: paginator),
          ).called(1);
        },
        input: paginator,
        expectedResult: null,
        expectedFailure: const CannotGetPokemons(),
      ),
    ];

    for (final tc in cases) {
      final (
        :testName,
        :setup,
        :verify,
        :input,
        :expectedResult,
        :expectedFailure,
      ) = tc;
      test(testName, () async {
        //arrange
        setup();
        final useCase = GetPokemons(pokemonRepository);
        //act
        final result = await useCase(paginator: input);
        //assert
        result.fold(
          onSuccess: (data) {
            expect(data.pokemons, equals(expectedResult?.pokemons));
            expect(data.paginator.page, equals(expectedResult?.paginator.page));
            expect(
              data.paginator.limit,
              equals(expectedResult?.paginator.limit),
            );
            expect(
              data.paginator.totalItems,
              equals(expectedResult?.paginator.totalItems),
            );
          },
          onError: (failure) {
            expect(failure, equals(expectedFailure));
          },
        );
        verify();
      });
    }
  });
}
