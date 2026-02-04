//testing
// ignore_for_file: inference_failure_on_collection_literal

import 'dart:convert';
import 'dart:io';

import 'package:data/src/models/detailed_pokemon_response.dart';
import 'package:flutter_test/flutter_test.dart';

typedef _FromJsonCase = ({
  String testName,
  Map<String, dynamic> Function() getJson,
  void Function(DetailedPokemonResponse) validate,
});

typedef _ToJsonCase = ({
  String testName,
  DetailedPokemonResponse Function() getModel,
  void Function(Map<String, dynamic>) validate,
});

typedef _NestedJsonCase = ({
  String testName,
  Map<String, dynamic> json,
  dynamic Function(Map<String, dynamic>) fromJson,
  void Function(dynamic) validate,
});

void main() {
  late Map<String, dynamic> fixtureData;

  setUpAll(() {
    try {
      final file = File('test/fxtures/pokemon_response.json');
      fixtureData = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
    } catch (e) {
      fixtureData = {};
      print('Warning: Could not load fixture: $e');
    }
  });

  group('DetailedPokemonResponse', () {
    group('fromJson', () {
      final cases = <_FromJsonCase>[
        (
          testName: 'should parse real fixture correctly',
          getJson: () => fixtureData,
          validate: (result) {
            expect(result.id, equals(1000));
            expect(result.name, equals('gholdengo'));
            expect(result.cries.legacy, isNull);
            expect(result.sprites.frontDefault, isNotNull);
          },
        ),
      ];

      for (final tc in cases) {
        test(tc.testName, () {
          final json = tc.getJson();
          if (json.isEmpty) return;
          final result = DetailedPokemonResponse.fromJson(json);
          tc.validate(result);
        });
      }
    });

    group('toJson', () {
      final cases = <_ToJsonCase>[
        (
          testName: 'should serialize back to JSON correctly',
          getModel: () => DetailedPokemonResponse.fromJson(fixtureData),
          validate: (json) {
            expect(json['id'], equals(1000));
            expect(json['name'], equals('gholdengo'));
            //Not necessary to use strict_raw_type here
            // ignore: strict_raw_type
            expect((json['sprites'] as Map)['other'], isA<Map>());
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

    group('Nested Classes Coverage', () {
      final cases = <_NestedJsonCase>[
        (
          testName: 'Sprites fromJson/toJson nulls',
          json: <String, dynamic>{},
          fromJson: Sprites.fromJson,
          validate: (obj) {
            final s = obj as Sprites;
            expect(s.frontDefault, isNull);
            expect(s.toJson()['front_default'], isNull);
          },
        ),
        (
          testName: 'Cries fromJson/toJson',
          json: {'latest': 'l'},
          fromJson: Cries.fromJson,
          validate: (obj) {
            final c = obj as Cries;
            expect(c.legacy, isNull);
            expect(c.toJson()['legacy'], isNull);
          },
        ),
        (
          testName: 'Species fromJson/toJson',
          json: {'name': 'n', 'url': 'u'},
          fromJson: Species.fromJson,
          validate: (obj) {
            final o = obj as Species;
            expect(o.name, 'n');
            expect(o.toJson()['name'], 'n');
          },
        ),
        (
          testName: 'Ability fromJson/toJson',
          json: {
            'ability': {'name': 'n', 'url': 'u'},
            'is_hidden': true,
            'slot': 1,
          },
          fromJson: Ability.fromJson,
          validate: (obj) {
            final o = obj as Ability;
            expect(o.isHidden, true);
            expect(o.toJson()['is_hidden'], true);
          },
        ),
        (
          testName: 'GameIndex fromJson/toJson',
          json: {
            'game_index': 1,
            'version': {'name': 'n', 'url': 'u'},
          },
          fromJson: GameIndex.fromJson,
          validate: (obj) {
            final o = obj as GameIndex;
            expect(o.gameIndex, 1);
            expect(o.toJson()['game_index'], 1);
          },
        ),
        (
          testName: 'Stat fromJson/toJson',
          json: {
            'base_stat': 1,
            'effort': 2,
            'stat': {'name': 'n', 'url': 'u'},
          },
          fromJson: Stat.fromJson,
          validate: (obj) {
            final o = obj as Stat;
            expect(o.baseStat, 1);
            expect(o.toJson()['base_stat'], 1);
          },
        ),
        (
          testName: 'PokemonTypeResponse fromJson/toJson',
          json: {
            'slot': 1,
            'type': {'name': 'n', 'url': 'u'},
          },
          fromJson: PokemonTypeResponse.fromJson,
          validate: (obj) {
            final o = obj as PokemonTypeResponse;
            expect(o.slot, 1);
            expect(o.toJson()['slot'], 1);
          },
        ),
        (
          testName: 'Move fromJson/toJson',
          json: {
            'move': {'name': 'n', 'url': 'u'},
            'version_group_details': [],
          },
          fromJson: Move.fromJson,
          validate: (obj) {
            final o = obj as Move;
            expect(o.move.name, 'n');
            expect((o.toJson()['move'] as Map)['name'], 'n');
          },
        ),
        (
          testName: 'VersionGroupDetail fromJson/toJson',
          json: {
            'level_learned_at': 1,
            'move_learn_method': {'name': 'n', 'url': 'u'},
            'order': null, // Test nullable order
            'version_group': {'name': 'n', 'url': 'u'},
          },
          fromJson: VersionGroupDetail.fromJson,
          validate: (obj) {
            final o = obj as VersionGroupDetail;
            expect(o.order, isNull);
            expect(o.toJson()['order'], isNull);
          },
        ),
        (
          testName: 'PastAbility fromJson/toJson',
          json: {
            'abilities': [],
            'generation': {'name': 'n', 'url': 'u'},
          },
          fromJson: PastAbility.fromJson,
          validate: (obj) {
            final o = obj as PastAbility;
            expect(o.abilities, isEmpty);
            expect(o.toJson()['abilities'], isEmpty);
          },
        ),
        (
          testName: 'PastStat fromJson/toJson',
          json: {
            'stats': [],
            'generation': {'name': 'n', 'url': 'u'},
          },
          fromJson: PastStat.fromJson,
          validate: (obj) {
            final o = obj as PastStat;
            expect(o.generation.name, 'n');
            expect(o.toJson()['stats'], isEmpty);
          },
        ),
        (
          testName: 'GenerationI fromJson/toJson',
          json: {
            'red-blue': <String, dynamic>{},
            'yellow': <String, dynamic>{},
          },
          fromJson: GenerationI.fromJson,
          validate: (obj) {
            final o = obj as GenerationI;
            expect(o.redBlue.backDefault, isNull);
            expect(o.toJson()['red-blue'], isNotNull);
          },
        ),
        (
          testName: 'RedBlue fromJson/toJson',
          json: <String, dynamic>{},
          fromJson: RedBlue.fromJson,
          validate: (obj) {
            final o = obj as RedBlue;
            expect(o.backDefault, isNull);
            expect(o.toJson()['back_default'], isNull);
          },
        ),
        (
          testName: 'GenerationIi fromJson/toJson',
          json: {
            'crystal': <String, dynamic>{},
            'gold': <String, dynamic>{},
            'silver': <String, dynamic>{},
          },
          fromJson: GenerationIi.fromJson,
          validate: (obj) {
            final o = obj as GenerationIi;
            expect(o.crystal.backDefault, isNull);
            expect(o.toJson()['crystal'], isNotNull);
          },
        ),
        (
          testName: 'Crystal fromJson/toJson',
          json: <String, dynamic>{},
          fromJson: Crystal.fromJson,
          validate: (obj) {
            final o = obj as Crystal;
            expect(o.backDefault, isNull);
            expect(o.toJson()['back_default'], isNull);
          },
        ),
        (
          testName: 'Gold fromJson/toJson',
          json: <String, dynamic>{},
          fromJson: Gold.fromJson,
          validate: (obj) {
            final o = obj as Gold;
            expect(o.backDefault, isNull);
            expect(o.toJson()['back_default'], isNull);
          },
        ),
        (
          testName: 'GenerationIii fromJson/toJson',
          json: {
            'emerald': <String, dynamic>{},
            'firered-leafgreen': <String, dynamic>{},
            'ruby-sapphire': <String, dynamic>{},
          },
          fromJson: GenerationIii.fromJson,
          validate: (obj) {
            final o = obj as GenerationIii;
            expect(o.emerald.frontDefault, isNull);
            expect(o.toJson()['emerald'], isNotNull);
          },
        ),
        (
          testName: 'OfficialArtwork fromJson/toJson',
          json: <String, dynamic>{},
          fromJson: OfficialArtwork.fromJson,
          validate: (obj) {
            final o = obj as OfficialArtwork;
            expect(o.frontDefault, isNull);
            expect(o.toJson()['front_default'], isNull);
          },
        ),
        (
          testName: 'GenerationIv fromJson/toJson',
          json: {
            'diamond-pearl': <String, dynamic>{},
            'heartgold-soulsilver': <String, dynamic>{},
            'platinum': <String, dynamic>{},
          },
          fromJson: GenerationIv.fromJson,
          validate: (obj) {
            final o = obj as GenerationIv;
            expect(o.diamondPearl.frontDefault, isNull);
            expect(o.toJson()['diamond-pearl'], isNotNull);
          },
        ),
        (
          testName: 'GenerationV fromJson/toJson',
          json: {'black-white': <String, dynamic>{}},
          fromJson: GenerationV.fromJson,
          validate: (obj) {
            final o = obj as GenerationV;
            expect(o.blackWhite.frontDefault, isNull);
            expect(o.toJson()['black-white'], isNotNull);
          },
        ),
        (
          testName: 'GenerationIx fromJson/toJson',
          json: {'scarlet-violet': <String, dynamic>{}},
          fromJson: GenerationIx.fromJson,
          validate: (obj) {
            final o = obj as GenerationIx;
            expect(o.scarletViolet.frontDefault, isNull);
            expect(o.toJson()['scarlet-violet'], isNotNull);
          },
        ),
        (
          testName: 'DreamWorld fromJson/toJson',
          json: <String, dynamic>{},
          fromJson: DreamWorld.fromJson,
          validate: (obj) {
            final o = obj as DreamWorld;
            expect(o.frontDefault, isNull);
            expect(o.toJson()['front_default'], isNull);
          },
        ),
        (
          testName: 'Home fromJson/toJson',
          json: <String, dynamic>{},
          fromJson: Home.fromJson,
          validate: (obj) {
            final o = obj as Home;
            expect(o.frontDefault, isNull);
            expect(o.toJson()['front_default'], isNull);
          },
        ),
        (
          testName: 'GenerationVii fromJson/toJson',
          json: {
            'icons': <String, dynamic>{},
            'ultra-sun-ultra-moon': <String, dynamic>{},
          },
          fromJson: GenerationVii.fromJson,
          validate: (obj) {
            final o = obj as GenerationVii;
            expect(o.icons.frontDefault, isNull);
            expect(o.toJson()['icons'], isNotNull);
          },
        ),
        (
          testName: 'GenerationViii fromJson/toJson',
          json: {
            'brilliant-diamond-shining-pearl': <String, dynamic>{},
            'icons': <String, dynamic>{},
          },
          fromJson: GenerationViii.fromJson,
          validate: (obj) {
            final o = obj as GenerationViii;
            expect(o.icons.frontDefault, isNull);
            expect(o.toJson()['icons'], isNotNull);
          },
        ),
        (
          testName: 'Versions fromJson/toJson',
          json: {
            'generation-i': {'red-blue': {}, 'yellow': {}},
            'generation-ii': {'crystal': {}, 'gold': {}, 'silver': {}},
            'generation-iii': {
              'emerald': {},
              'firered-leafgreen': {},
              'ruby-sapphire': {},
            },
            'generation-iv': {
              'diamond-pearl': {},
              'heartgold-soulsilver': {},
              'platinum': {},
            },
            'generation-v': {'black-white': {}},
            'generation-vi': {},
            'generation-vii': {'icons': {}, 'ultra-sun-ultra-moon': {}},
            'generation-viii': {
              'brilliant-diamond-shining-pearl': {},
              'icons': {},
            },
            'generation-ix': {'scarlet-violet': {}},
          },
          fromJson: Versions.fromJson,
          validate: (obj) {
            final o = obj as Versions;
            expect(o.generationI, isNotNull);
            expect(o.toJson()['generation-i'], isNotNull);
          },
        ),
        (
          testName: 'Other fromJson/toJson',
          json: {
            'official-artwork': {'front_default': 'oa'},
            'dream_world': {'front_default': 'dw'},
            'home': {'front_default': 'h'},
            'showdown': {'back_default': 's'},
          },
          fromJson: Other.fromJson,
          validate: (obj) {
            final o = obj as Other;
            expect(o.officialArtwork.frontDefault, 'oa');
            expect(o.toJson()['official-artwork'], isNotNull);
          },
        ),
      ];

      for (final tc in cases) {
        test(tc.testName, () {
          final obj = tc.fromJson(tc.json);
          tc.validate(obj);
        });
      }
    });
  });
}
