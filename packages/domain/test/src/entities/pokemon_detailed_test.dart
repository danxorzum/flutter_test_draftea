import 'package:domain/src/entities/pokemon_detailed.dart';
import 'package:domain/src/enums/pokemon_type.dart';
import 'package:test/test.dart';

typedef _EqualityCase = ({
  String testName,
  PokemonDetailed pokemon1,
  PokemonDetailed pokemon2,
  bool expectedEqual,
});

void main() {
  group('PokemonDetailed', () {
    const pokemon = PokemonDetailed(
      name: 'Pikachu',
      id: '25',
      height: 4,
      weight: 60,
      imagesUrls: ['url1', 'url2'],
      types: [PokemonType.electric],
    );

    group('constructor', () {
      test('should create pokemon with given properties', () {
        expect(pokemon.name, equals('Pikachu'));
        expect(pokemon.id, equals('25'));
        expect(pokemon.height, equals(4));
        expect(pokemon.weight, equals(60));
        expect(pokemon.imagesUrls, equals(['url1', 'url2']));
        expect(pokemon.types, equals([PokemonType.electric]));
      });
    });

    group('equality', () {
      final cases = <_EqualityCase>[
        (
          testName: 'should be equal when all properties are the same',
          pokemon1: const PokemonDetailed(
            name: 'Pikachu',
            id: '25',
            height: 4,
            weight: 60,
            imagesUrls: ['url1'],
            types: [PokemonType.electric],
          ),
          pokemon2: const PokemonDetailed(
            name: 'Pikachu',
            id: '25',
            height: 4,
            weight: 60,
            imagesUrls: ['url1'],
            types: [PokemonType.electric],
          ),
          expectedEqual: true,
        ),
        (
          testName: 'should not be equal when properties differ',
          pokemon1: const PokemonDetailed(
            name: 'Pikachu',
            id: '25',
            height: 4,
            weight: 60,
            imagesUrls: ['url1'],
            types: [PokemonType.electric],
          ),
          pokemon2: const PokemonDetailed(
            name: 'Raichu',
            id: '26',
            height: 8,
            weight: 300,
            imagesUrls: ['url2'],
            types: [PokemonType.electric],
          ),
          expectedEqual: false,
        ),
      ];

      for (final tc in cases) {
        final (:testName, :pokemon1, :pokemon2, :expectedEqual) = tc;
        test(testName, () {
          expect(pokemon1 == pokemon2, equals(expectedEqual));
        });
      }
    });

    group('JSON serialization', () {
      test('should create PokemonDetailed from JSON', () {
        // arrange
        final json = <String, dynamic>{
          'name': 'Pikachu',
          'id': '25',
          'height': 4,
          'weight': 60,
          'imagesUrls': ['url1', 'url2'],
          'types': ['electric'],
        };

        // act
        final deserialized = PokemonDetailed.fromJson(json);

        // assert
        expect(deserialized, equals(pokemon));
      });

      test('should convert PokemonDetailed to JSON', () {
        // act
        final json = pokemon.toJson();

        // assert
        expect(json['name'], equals('Pikachu'));
        expect(json['id'], equals('25'));
        expect(json['height'], equals(4));
        expect(json['weight'], equals(60));
        expect(json['imagesUrls'], equals(['url1', 'url2']));
        expect(json['types'], equals(['electric']));
      });
    });
  });
}
