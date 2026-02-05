import 'package:data/src/data/shared_preference_pokemon_data_source.dart';
import 'package:data/src/repositories/cache_pokemons_proxy_repository.dart';
import 'package:domain/domain.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockPokemonsRepository extends Mock implements PokemonsRepository {}

class MockSharedPreferencePokemonDataSource extends Mock
    implements SharedPreferencePokemonDataSource {}

void main() {
  late MockPokemonsRepository repository;
  late MockSharedPreferencePokemonDataSource cacheDataSource;
  late CachePokemonsProxyRepository proxyRepository;

  setUp(() {
    repository = MockPokemonsRepository();
    cacheDataSource = MockSharedPreferencePokemonDataSource();
    proxyRepository = CachePokemonsProxyRepository(
      repository: repository,
      cacheDataSource: cacheDataSource,
    );
  });

  group('CachePokemonsProxyRepository', () {
    const id = '1';
    const pokemon = PokemonDetailed(
      id: id,
      name: 'bulbasaur',
      height: 7,
      weight: 69,
      types: [PokemonType.grass],
      imagesUrls: [],
    );
    const paginator = Paginator(page: 0);
    const pokemons = [
      Pokemon(id: '1', name: 'bulbasaur', imageUrl: 'url'),
    ];

    group('getPokemonById', () {
      test(
        'should return from repository and save to cache on success',
        () async {
          // Arrange
          when(() => repository.getPokemonById(id: id)).thenAnswer(
            (_) async => const Success(pokemon),
          );
          when(() => cacheDataSource.setPokemon(pokemon)).thenAnswer(
            (_) async {},
          );

          // Act
          final result = await proxyRepository.getPokemonById(id: id);

          // Assert
          expect(
            result,
            isA<Success<PokemonDetailed, GetPokemonRepositoryError>>(),
          );
          expect((result as Success).value, equals(pokemon));
          verify(() => repository.getPokemonById(id: id)).called(1);
          verify(() => cacheDataSource.setPokemon(pokemon)).called(1);
        },
      );

      test('should return from cache when repository fails', () async {
        // Arrange
        when(() => repository.getPokemonById(id: id)).thenAnswer(
          (_) async => const Failure(RepoCannotGetPokemon()),
        );
        when(() => cacheDataSource.getPokemonById(id)).thenAnswer(
          (_) async => pokemon,
        );

        // Act
        final result = await proxyRepository.getPokemonById(id: id);

        // Assert
        expect(
          result,
          isA<Success<PokemonDetailed, GetPokemonRepositoryError>>(),
        );
        expect((result as Success).value, equals(pokemon));
        verify(() => repository.getPokemonById(id: id)).called(1);
        verify(() => cacheDataSource.getPokemonById(id)).called(1);
      });

      test(
        'should return failure when both repository and cache fail',
        () async {
          // Arrange
          when(() => repository.getPokemonById(id: id)).thenAnswer(
            (_) async => const Failure(RepoCannotGetPokemon()),
          );
          when(() => cacheDataSource.getPokemonById(id)).thenAnswer(
            (_) async => null,
          );

          // Act
          final result = await proxyRepository.getPokemonById(id: id);

          // Assert
          expect(
            result,
            isA<Failure<PokemonDetailed, GetPokemonRepositoryError>>(),
          );
          expect((result as Failure).value, isA<RepoCannotGetPokemon>());
          verify(() => repository.getPokemonById(id: id)).called(1);
          verify(() => cacheDataSource.getPokemonById(id)).called(1);
        },
      );
    });

    group('getPokemons', () {
      test(
        'should return from repository and save to cache on success',
        () async {
          // Arrange
          const data = (pokemons: pokemons, paginator: paginator);
          when(() => repository.getPokemons(paginator: paginator)).thenAnswer(
            (_) async => const Success(data),
          );
          when(
            () => cacheDataSource.setPokemons(
              pokemons: pokemons,
              paginator: paginator,
            ),
          ).thenAnswer((_) async {});

          // Act
          final result = await proxyRepository.getPokemons(
            paginator: paginator,
          );

          // Assert
          expect(
            result,
            isA<
              Success<
                ({Paginator paginator, List<Pokemon> pokemons}),
                GetPokemonsRepositoryError
              >
            >(),
          );
          final value = (result as Success).value;
          expect(value.pokemons, equals(pokemons));
          expect(value.paginator, equals(paginator));

          verify(() => repository.getPokemons(paginator: paginator)).called(1);
          verify(
            () => cacheDataSource.setPokemons(
              pokemons: pokemons,
              paginator: paginator,
            ),
          ).called(1);
        },
      );

      test('should return from cache when repository fails', () async {
        // Arrange
        const data = (pokemons: pokemons, paginator: paginator);
        when(() => repository.getPokemons(paginator: paginator)).thenAnswer(
          (_) async => const Failure(RepoCannotGetPokemons()),
        );
        when(() => cacheDataSource.getPokemons(paginator.page)).thenAnswer(
          (_) async => data,
        );

        // Act
        final result = await proxyRepository.getPokemons(paginator: paginator);

        // Assert
        expect(
          result,
          isA<
            Success<
              ({Paginator paginator, List<Pokemon> pokemons}),
              GetPokemonsRepositoryError
            >
          >(),
        );
        final value = (result as Success).value;
        expect(value.pokemons, equals(pokemons));
        expect(value.paginator, equals(paginator));

        verify(() => repository.getPokemons(paginator: paginator)).called(1);
        verify(() => cacheDataSource.getPokemons(paginator.page)).called(1);
      });
    });
  });
}
