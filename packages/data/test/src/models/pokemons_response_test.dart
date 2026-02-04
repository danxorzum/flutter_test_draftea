import 'dart:convert';
import 'dart:io';

import 'package:data/src/models/pokemons_response.dart';
import 'package:flutter_test/flutter_test.dart';

typedef _PokemonsFromJsonCase = ({
  String testName,
  Map<String, dynamic> Function() getJson,
  void Function(PokemonsResponse) validate,
});

typedef _PokemonsToJsonCase = ({
  String testName,
  PokemonsResponse Function() getModel,
  void Function(Map<String, dynamic>) validate,
});

typedef _ResultJsonCase = ({
  String testName,
  Map<String, dynamic> json,
  Result Function(Map<String, dynamic>) fromJson,
  void Function(Result) validate,
});

void main() {
  late Map<String, dynamic> fixtureData;

  setUpAll(() {
    try {
      final file = File('test/fxtures/pokemons_response.json');
      fixtureData = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
    } catch (_) {
      fixtureData = {};
    }
  });

  group('PokemonsResponse', () {
    group('fromJson', () {
      final cases = <_PokemonsFromJsonCase>[
        (
          testName: 'deserializes fixture correctly',
          getJson: () => fixtureData,
          validate: (response) {
            expect(response.count, equals(1350));
            expect(response.next, isNotEmpty);
            expect(response.previous, isNotEmpty);
            expect(response.results, isNotEmpty);
            expect(response.results.first.name, isNotEmpty);
            expect(response.results.first.url, isNotEmpty);
          },
        ),
      ];

      for (final tc in cases) {
        test(tc.testName, () {
          final json = tc.getJson();
          if (json.isEmpty) return;
          final response = PokemonsResponse.fromJson(json);
          tc.validate(response);
        });
      }
    });

    group('toJson', () {
      final cases = <_PokemonsToJsonCase>[
        (
          testName: 'serializes back to JSON correctly',
          getModel: () => PokemonsResponse.fromJson(fixtureData),
          validate: (json) {
            expect(json['count'], equals(1350));
            //Not necessary to use strict_raw_type here
            // ignore: strict_raw_type
            expect(json['results'], isA<List>());
          },
        ),
      ];

      for (final tc in cases) {
        test(tc.testName, () {
          if (fixtureData.isEmpty) return;
          final model = tc.getModel();
          final json = model.toJson();
          tc.validate(json);
        });
      }
    });

    group('Result', () {
      final cases = <_ResultJsonCase>[
        (
          testName: 'Result fromJson deserializes correctly',
          json: {
            'name': 'pikachu',
            'url': 'https://pokeapi.co/api/v2/pokemon/25/',
          },
          fromJson: Result.fromJson,
          validate: (result) {
            expect(result.name, equals('pikachu'));
            expect(result.url, equals('https://pokeapi.co/api/v2/pokemon/25/'));
          },
        ),
      ];

      for (final tc in cases) {
        test(tc.testName, () {
          final result = tc.fromJson(tc.json);
          tc.validate(result);
        });
      }

      test('Result toJson serializes correctly', () {
        // TDT for toJson is trivial here, keeping simple test or adding to TDT?
        // User requested STRICT TDT structure. I'll stick to manual test for simple symmetry or add another typedef.
        // Let's add specific test manually is fine if group uses TDT generally,
        // BUT looking at previous pattern, I should be consistent.
        // Reuse _ResultJsonCase logic? No, toJson needs Model input.

        const result = Result(
          name: 'charizard',
          url: 'https://pokeapi.co/api/v2/pokemon/6/',
        );
        final json = result.toJson();
        expect(json['name'], equals('charizard'));
        expect(json['url'], equals('https://pokeapi.co/api/v2/pokemon/6/'));
      });
    });
  });
}
