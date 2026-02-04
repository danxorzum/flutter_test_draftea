import 'package:data/src/mappers/pokemon_mapper.dart';
import 'package:data/src/models/detailed_pokemon_response.dart';
import 'package:domain/domain.dart';
import 'package:flutter_test/flutter_test.dart';

typedef _PokemonMapperCase = ({
  String testName,
  DetailedPokemonResponse response,
  PokemonDetailed expectedEntity,
  List<String> expectedImagesUrls,
});

void main() {
  group('PokemonMapper', () {
    group('pokemonResponseToEntity', () {
      final cases = <_PokemonMapperCase>[
        (
          testName: 'should convert properly with types and sprites',
          response: const DetailedPokemonResponse(
            id: 1,
            name: 'bulbasaur',
            sprites: Sprites(
              frontDefault: 'front_default_url',
              backDefault: 'back_default_url',
              frontShiny: 'front_shiny_url',
              backShiny: 'back_shiny_url',
              frontFemale: 'front_female_url',
              backFemale: 'back_female_url',
              frontShinyFemale: 'front_shiny_female_url',
              backShinyFemale: 'back_shiny_female_url',
            ),
            abilities: [],
            baseExperience: 64,
            cries: Cries(latest: '', legacy: ''),
            forms: [],
            gameIndices: [],
            height: 7,
            heldItems: [],
            isDefault: true,
            locationAreaEncounters: '',
            moves: [],
            order: 1,
            pastAbilities: [],
            pastStats: [],
            pastTypes: [],
            species: Species(name: 'bulbasaur', url: ''),
            stats: [],
            types: [
              PokemonTypeResponse(
                slot: 1,
                type: Species(name: 'grass', url: 'url'),
              ),
              PokemonTypeResponse(
                slot: 2,
                type: Species(name: 'poison', url: 'url'),
              ),
            ],
            weight: 69,
          ),
          expectedEntity: const PokemonDetailed(
            id: '1',
            name: 'bulbasaur',
            height: 7,
            weight: 69,
            types: [PokemonType.grass, PokemonType.poison],
            imagesUrls: [],
          ),
          expectedImagesUrls: [
            'front_default_url',
            'back_default_url',
            'front_female_url',
            'back_female_url',
            'front_shiny_url',
            'back_shiny_url',
            'front_shiny_female_url',
            'back_shiny_female_url',
          ],
        ),
        (
          testName: 'should map unknown type to PokemonType.unknown',
          response: const DetailedPokemonResponse(
            id: 999,
            name: 'glitch',
            sprites: Sprites(
              frontDefault: 'front_default_url',
              backDefault: 'back_default_url',
              frontShiny: 'front_shiny_url',
              backShiny: 'back_shiny_url',
              frontFemale: null,
              backFemale: null,
              frontShinyFemale: null,
              backShinyFemale: null,
            ),
            abilities: [],
            baseExperience: 100,
            cries: Cries(latest: '', legacy: ''),
            forms: [],
            gameIndices: [],
            height: 10,
            heldItems: [],
            isDefault: true,
            locationAreaEncounters: '',
            moves: [],
            order: 1,
            pastAbilities: [],
            pastStats: [],
            pastTypes: [],
            species: Species(name: 'glitch', url: ''),
            stats: [],
            types: [
              PokemonTypeResponse(
                slot: 1,
                type: Species(name: 'imaginary_type', url: 'url'),
              ),
            ],
            weight: 100,
          ),
          expectedEntity: const PokemonDetailed(
            id: '999',
            name: 'glitch',
            height: 10,
            weight: 100,
            types: [PokemonType.unknown],
            imagesUrls: [],
          ),
          expectedImagesUrls: [
            'front_default_url',
            'back_default_url',
            'front_shiny_url',
            'back_shiny_url',
          ],
        ),
        (
          testName: 'should handle empty types list',
          response: const DetailedPokemonResponse(
            id: 0,
            name: 'missingno',
            sprites: Sprites(
              frontDefault: 'front_url',
              backDefault: 'back_url',
              frontShiny: 'shiny_front',
              backShiny: 'shiny_back',
              frontFemale: null,
              backFemale: null,
              frontShinyFemale: null,
              backShinyFemale: null,
            ),
            abilities: [],
            baseExperience: 0,
            cries: Cries(latest: '', legacy: ''),
            forms: [],
            gameIndices: [],
            height: 0,
            heldItems: [],
            isDefault: true,
            locationAreaEncounters: '',
            moves: [],
            order: 0,
            pastAbilities: [],
            pastStats: [],
            pastTypes: [],
            species: Species(name: 'missingno', url: ''),
            stats: [],
            types: [],
            weight: 0,
          ),
          expectedEntity: const PokemonDetailed(
            id: '0',
            name: 'missingno',
            height: 0,
            weight: 0,
            types: [],
            imagesUrls: [],
          ),
          expectedImagesUrls: [
            'front_url',
            'back_url',
            'shiny_front',
            'shiny_back',
          ],
        ),
      ];

      for (final tc in cases) {
        final (:testName, :response, :expectedEntity, :expectedImagesUrls) = tc;
        test(testName, () {
          // act
          final result = PokemonMapper.pokemonResponseToEntity(response);

          // assert
          expect(result.id, equals(expectedEntity.id));
          expect(result.name, equals(expectedEntity.name));
          expect(result.height, equals(expectedEntity.height));
          expect(result.weight, equals(expectedEntity.weight));
          expect(result.types, equals(expectedEntity.types));
          expect(result.imagesUrls, equals(expectedImagesUrls));
        });
      }
    });
  });
}
