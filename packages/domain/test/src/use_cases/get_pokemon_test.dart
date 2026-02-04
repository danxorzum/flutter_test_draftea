import 'package:domain/src/core/result/result.dart';
import 'package:domain/src/entities/pokemon_detailed.dart';
import 'package:domain/src/enums/pokemon_type.dart';
import 'package:domain/src/repositories/pokemons_repository.dart';
import 'package:domain/src/use_cases/get_pokemon.dart';
import 'package:mocktail/mocktail.dart';
import 'package:test/test.dart';

class MockPokemonRepository extends Mock implements PokemonsRepository {}

typedef _Case = ({
  String testName,
  void Function() setup,
  void Function() verify,
  String input,
  PokemonDetailed? expectedResult,
  GetPokemonFailure? expectedFailure,
});

void main() {
  final pokemonRepository = MockPokemonRepository();

  setUp(() {
    reset(pokemonRepository);
  });

  group('GetPokemon', () {
    const pokemon = PokemonDetailed(
      name: 'pokemon',
      id: '1',
      height: 10,
      weight: 10,
      imagesUrls: ['url1'],
      types: [PokemonType.normal],
    );

    final cases = <_Case>[
      (
        testName: 'should return pokemon',
        setup: () {
          when(() => pokemonRepository.getPokemonById(id: '1')).thenAnswer(
            (invocation) async => const Success(pokemon),
          );
        },
        verify: () {
          verify(() => pokemonRepository.getPokemonById(id: '1')).called(1);
        },
        input: '1',
        expectedResult: pokemon,
        expectedFailure: null,
      ),
      (
        testName: 'should return PokemonNotFound',
        setup: () {
          when(() => pokemonRepository.getPokemonById(id: '2')).thenAnswer(
            (invocation) async => const Failure(PokemonIdNotFound()),
          );
        },
        verify: () {
          verify(() => pokemonRepository.getPokemonById(id: '2')).called(1);
        },
        input: '2',
        expectedResult: null,
        expectedFailure: const PokemonNotFound(),
      ),
      (
        testName: 'should return CannotGetPokemon',
        setup: () {
          when(() => pokemonRepository.getPokemonById(id: '2')).thenAnswer(
            (invocation) async => const Failure(RepoCannotGetPokemon()),
          );
        },
        verify: () {
          verify(() => pokemonRepository.getPokemonById(id: '2')).called(1);
        },
        input: '2',
        expectedResult: null,
        expectedFailure: const CannotGetPokemon(),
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
        final useCase = GetPokemon(pokemonRepository);
        //act
        final result = await useCase.byId(input);
        //assert
        result.fold(
          onSuccess: (pokemon) {
            expect(pokemon, equals(expectedResult));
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
