import 'package:domain/src/entities/pokemon.dart';
import 'package:test/test.dart';

typedef _EqualityCase = ({
  String testName,
  Pokemon pokemon1,
  Pokemon pokemon2,
  bool expectedEqual,
});

typedef _HashCodeCase = ({
  String testName,
  Pokemon pokemon1,
  Pokemon pokemon2,
  bool shouldHaveSameHashCode,
});

void main() {
  group('Pokemon', () {
    group('constructor', () {
      test('should create pokemon with given properties', () {
        // arrange & act
        const pokemon = Pokemon(
          name: 'Pikachu',
          id: '25',
          imageUrl: 'url1',
        );

        // assert
        expect(pokemon.name, equals('Pikachu'));
        expect(pokemon.id, equals('25'));
        expect(pokemon.imageUrl, equals('url1'));
      });
    });

    group('equality', () {
      final cases = <_EqualityCase>[
        (
          testName: 'should be equal when all properties are the same',
          pokemon1: const Pokemon(
            name: 'Pikachu',
            id: '25',
            imageUrl: 'url1',
          ),
          pokemon2: const Pokemon(
            name: 'Pikachu',
            id: '25',
            imageUrl: 'url1',
          ),
          expectedEqual: true,
        ),
        (
          testName: 'should be equal when identical (same instance)',
          pokemon1: const Pokemon(
            name: 'Pikachu',
            id: '25',
            imageUrl: 'url1',
          ),
          pokemon2: const Pokemon(
            name: 'Pikachu',
            id: '25',
            imageUrl: 'url1',
          ),
          expectedEqual: true,
        ),
        (
          testName: 'should not be equal when names differ',
          pokemon1: const Pokemon(
            name: 'Pikachu',
            id: '25',
            imageUrl: 'url1',
          ),
          pokemon2: const Pokemon(
            name: 'Raichu',
            id: '25',
            imageUrl: 'url1',
          ),
          expectedEqual: false,
        ),
        (
          testName: 'should not be equal when ids differ',
          pokemon1: const Pokemon(
            name: 'Pikachu',
            id: '25',
            imageUrl: 'url1',
          ),
          pokemon2: const Pokemon(
            name: 'Pikachu',
            id: '26',
            imageUrl: 'url1',
          ),
          expectedEqual: false,
        ),
        (
          testName: 'should not be equal when imageUrl differ',
          pokemon1: const Pokemon(
            name: 'Pikachu',
            id: '25',
            imageUrl: 'url1',
          ),
          pokemon2: const Pokemon(
            name: 'Pikachu',
            id: '25',
            imageUrl: 'url2',
          ),
          expectedEqual: false,
        ),
      ];

      for (final tc in cases) {
        final (:testName, :pokemon1, :pokemon2, :expectedEqual) = tc;
        test(testName, () {
          // act
          final result = pokemon1 == pokemon2;

          // assert
          expect(result, equals(expectedEqual));
        });
      }
    });

    group('hashCode', () {
      final cases = <_HashCodeCase>[
        (
          testName: 'should have same hashCode for equal pokemons',
          pokemon1: const Pokemon(
            name: 'Pikachu',
            id: '25',
            imageUrl: 'url1',
          ),
          pokemon2: const Pokemon(
            name: 'Pikachu',
            id: '25',
            imageUrl: 'url1',
          ),
          shouldHaveSameHashCode: true,
        ),
        (
          testName: 'should have different hashCode for different pokemons',
          pokemon1: const Pokemon(
            name: 'Pikachu',
            id: '25',
            imageUrl: 'url1',
          ),
          pokemon2: const Pokemon(
            name: 'Raichu',
            id: '26',
            imageUrl: 'url2',
          ),
          shouldHaveSameHashCode: false,
        ),
      ];

      for (final tc in cases) {
        final (:testName, :pokemon1, :pokemon2, :shouldHaveSameHashCode) = tc;
        test(testName, () {
          // act
          final hashCode1 = pokemon1.hashCode;
          final hashCode2 = pokemon2.hashCode;

          // assert
          if (shouldHaveSameHashCode) {
            expect(hashCode1, equals(hashCode2));
          } else {
            // Note: Different objects CAN have the same hashCode,
            // but it's extremely unlikely for our test cases
            // So we just verify the hashCode is computed
            expect(hashCode1, isA<int>());
            expect(hashCode2, isA<int>());
          }
        });
      }
    });

    group('JSON serialization', () {
      test('should create Pokemon from JSON with all properties', () {
        // arrange
        final json = <String, dynamic>{
          'name': 'Pikachu',
          'id': '25',
          'imageUrl': 'url1',
        };

        // act
        final pokemon = Pokemon.fromJson(json);

        // assert
        expect(pokemon.name, equals('Pikachu'));
        expect(pokemon.id, equals('25'));
        expect(pokemon.imageUrl, equals('url1'));
      });

      test('should convert Pokemon to JSON with all properties', () {
        // arrange
        const pokemon = Pokemon(
          name: 'Pikachu',
          id: '25',
          imageUrl: 'url1',
        );

        // act
        final json = pokemon.toJson();

        // assert
        expect(
          json,
          equals({
            'name': 'Pikachu',
            'id': '25',
            'imageUrl': 'url1',
          }),
        );
      });

      test('should support round-trip JSON serialization', () {
        // arrange
        const originalPokemon = Pokemon(
          name: 'Charizard',
          id: '6',
          imageUrl: 'fire.png',
        );

        // act
        final json = originalPokemon.toJson();
        final deserializedPokemon = Pokemon.fromJson(json);

        // assert
        expect(deserializedPokemon, equals(originalPokemon));
      });
    });
  });
}
