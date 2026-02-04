// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'detailed_pokemon_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DetailedPokemonResponse _$DetailedPokemonResponseFromJson(
  Map json,
) => $checkedCreate(
  'DetailedPokemonResponse',
  json,
  ($checkedConvert) {
    final val = DetailedPokemonResponse(
      abilities: $checkedConvert(
        'abilities',
        (v) => (v as List<dynamic>)
            .map((e) => Ability.fromJson(Map<String, dynamic>.from(e as Map)))
            .toList(),
      ),
      baseExperience: $checkedConvert(
        'base_experience',
        (v) => (v as num).toInt(),
      ),
      cries: $checkedConvert(
        'cries',
        (v) => Cries.fromJson(Map<String, dynamic>.from(v as Map)),
      ),
      forms: $checkedConvert(
        'forms',
        (v) => (v as List<dynamic>)
            .map((e) => Species.fromJson(Map<String, dynamic>.from(e as Map)))
            .toList(),
      ),
      gameIndices: $checkedConvert(
        'game_indices',
        (v) => (v as List<dynamic>)
            .map((e) => GameIndex.fromJson(Map<String, dynamic>.from(e as Map)))
            .toList(),
      ),
      height: $checkedConvert('height', (v) => (v as num).toInt()),
      heldItems: $checkedConvert('held_items', (v) => v as List<dynamic>),
      id: $checkedConvert('id', (v) => (v as num).toInt()),
      isDefault: $checkedConvert('is_default', (v) => v as bool),
      locationAreaEncounters: $checkedConvert(
        'location_area_encounters',
        (v) => v as String,
      ),
      moves: $checkedConvert(
        'moves',
        (v) => (v as List<dynamic>)
            .map((e) => Move.fromJson(Map<String, dynamic>.from(e as Map)))
            .toList(),
      ),
      name: $checkedConvert('name', (v) => v as String),
      order: $checkedConvert('order', (v) => (v as num).toInt()),
      pastAbilities: $checkedConvert(
        'past_abilities',
        (v) => (v as List<dynamic>)
            .map(
              (e) => PastAbility.fromJson(Map<String, dynamic>.from(e as Map)),
            )
            .toList(),
      ),
      pastStats: $checkedConvert(
        'past_stats',
        (v) => (v as List<dynamic>)
            .map((e) => PastStat.fromJson(Map<String, dynamic>.from(e as Map)))
            .toList(),
      ),
      pastTypes: $checkedConvert('past_types', (v) => v as List<dynamic>),
      species: $checkedConvert(
        'species',
        (v) => Species.fromJson(Map<String, dynamic>.from(v as Map)),
      ),
      sprites: $checkedConvert(
        'sprites',
        (v) => Sprites.fromJson(Map<String, dynamic>.from(v as Map)),
      ),
      stats: $checkedConvert(
        'stats',
        (v) => (v as List<dynamic>)
            .map((e) => Stat.fromJson(Map<String, dynamic>.from(e as Map)))
            .toList(),
      ),
      types: $checkedConvert(
        'types',
        (v) => (v as List<dynamic>)
            .map(
              (e) => PokemonTypeResponse.fromJson(
                Map<String, dynamic>.from(e as Map),
              ),
            )
            .toList(),
      ),
      weight: $checkedConvert('weight', (v) => (v as num).toInt()),
    );
    return val;
  },
  fieldKeyMap: const {
    'baseExperience': 'base_experience',
    'gameIndices': 'game_indices',
    'heldItems': 'held_items',
    'isDefault': 'is_default',
    'locationAreaEncounters': 'location_area_encounters',
    'pastAbilities': 'past_abilities',
    'pastStats': 'past_stats',
    'pastTypes': 'past_types',
  },
);

Map<String, dynamic> _$DetailedPokemonResponseToJson(
  DetailedPokemonResponse instance,
) => <String, dynamic>{
  'abilities': instance.abilities.map((e) => e.toJson()).toList(),
  'base_experience': instance.baseExperience,
  'cries': instance.cries.toJson(),
  'forms': instance.forms.map((e) => e.toJson()).toList(),
  'game_indices': instance.gameIndices.map((e) => e.toJson()).toList(),
  'height': instance.height,
  'held_items': instance.heldItems,
  'id': instance.id,
  'is_default': instance.isDefault,
  'location_area_encounters': instance.locationAreaEncounters,
  'moves': instance.moves.map((e) => e.toJson()).toList(),
  'name': instance.name,
  'order': instance.order,
  'past_abilities': instance.pastAbilities.map((e) => e.toJson()).toList(),
  'past_stats': instance.pastStats.map((e) => e.toJson()).toList(),
  'past_types': instance.pastTypes,
  'species': instance.species.toJson(),
  'sprites': instance.sprites.toJson(),
  'stats': instance.stats.map((e) => e.toJson()).toList(),
  'types': instance.types.map((e) => e.toJson()).toList(),
  'weight': instance.weight,
};

PokemonTypeResponse _$PokemonTypeResponseFromJson(Map json) =>
    $checkedCreate('PokemonTypeResponse', json, ($checkedConvert) {
      final val = PokemonTypeResponse(
        slot: $checkedConvert('slot', (v) => (v as num).toInt()),
        type: $checkedConvert(
          'type',
          (v) => Species.fromJson(Map<String, dynamic>.from(v as Map)),
        ),
      );
      return val;
    });

Map<String, dynamic> _$PokemonTypeResponseToJson(
  PokemonTypeResponse instance,
) => <String, dynamic>{'slot': instance.slot, 'type': instance.type.toJson()};

Ability _$AbilityFromJson(Map json) =>
    $checkedCreate('Ability', json, ($checkedConvert) {
      final val = Ability(
        ability: $checkedConvert(
          'ability',
          (v) => v == null
              ? null
              : Species.fromJson(Map<String, dynamic>.from(v as Map)),
        ),
        isHidden: $checkedConvert('is_hidden', (v) => v as bool),
        slot: $checkedConvert('slot', (v) => (v as num).toInt()),
      );
      return val;
    }, fieldKeyMap: const {'isHidden': 'is_hidden'});

Map<String, dynamic> _$AbilityToJson(Ability instance) => <String, dynamic>{
  'ability': instance.ability?.toJson(),
  'is_hidden': instance.isHidden,
  'slot': instance.slot,
};

Species _$SpeciesFromJson(Map json) =>
    $checkedCreate('Species', json, ($checkedConvert) {
      final val = Species(
        name: $checkedConvert('name', (v) => v as String),
        url: $checkedConvert('url', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$SpeciesToJson(Species instance) => <String, dynamic>{
  'name': instance.name,
  'url': instance.url,
};

Cries _$CriesFromJson(Map json) =>
    $checkedCreate('Cries', json, ($checkedConvert) {
      final val = Cries(
        latest: $checkedConvert('latest', (v) => v as String),
        legacy: $checkedConvert('legacy', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$CriesToJson(Cries instance) => <String, dynamic>{
  'latest': instance.latest,
  'legacy': instance.legacy,
};

GameIndex _$GameIndexFromJson(Map json) =>
    $checkedCreate('GameIndex', json, ($checkedConvert) {
      final val = GameIndex(
        gameIndex: $checkedConvert('game_index', (v) => (v as num).toInt()),
        version: $checkedConvert(
          'version',
          (v) => Species.fromJson(Map<String, dynamic>.from(v as Map)),
        ),
      );
      return val;
    }, fieldKeyMap: const {'gameIndex': 'game_index'});

Map<String, dynamic> _$GameIndexToJson(GameIndex instance) => <String, dynamic>{
  'game_index': instance.gameIndex,
  'version': instance.version.toJson(),
};

Move _$MoveFromJson(Map json) =>
    $checkedCreate('Move', json, ($checkedConvert) {
      final val = Move(
        move: $checkedConvert(
          'move',
          (v) => Species.fromJson(Map<String, dynamic>.from(v as Map)),
        ),
        versionGroupDetails: $checkedConvert(
          'version_group_details',
          (v) => (v as List<dynamic>)
              .map(
                (e) => VersionGroupDetail.fromJson(
                  Map<String, dynamic>.from(e as Map),
                ),
              )
              .toList(),
        ),
      );
      return val;
    }, fieldKeyMap: const {'versionGroupDetails': 'version_group_details'});

Map<String, dynamic> _$MoveToJson(Move instance) => <String, dynamic>{
  'move': instance.move.toJson(),
  'version_group_details': instance.versionGroupDetails
      .map((e) => e.toJson())
      .toList(),
};

VersionGroupDetail _$VersionGroupDetailFromJson(Map json) => $checkedCreate(
  'VersionGroupDetail',
  json,
  ($checkedConvert) {
    final val = VersionGroupDetail(
      levelLearnedAt: $checkedConvert(
        'level_learned_at',
        (v) => (v as num).toInt(),
      ),
      moveLearnMethod: $checkedConvert(
        'move_learn_method',
        (v) => Species.fromJson(Map<String, dynamic>.from(v as Map)),
      ),
      order: $checkedConvert('order', (v) => (v as num?)?.toInt()),
      versionGroup: $checkedConvert(
        'version_group',
        (v) => Species.fromJson(Map<String, dynamic>.from(v as Map)),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'levelLearnedAt': 'level_learned_at',
    'moveLearnMethod': 'move_learn_method',
    'versionGroup': 'version_group',
  },
);

Map<String, dynamic> _$VersionGroupDetailToJson(VersionGroupDetail instance) =>
    <String, dynamic>{
      'level_learned_at': instance.levelLearnedAt,
      'move_learn_method': instance.moveLearnMethod.toJson(),
      'order': instance.order,
      'version_group': instance.versionGroup.toJson(),
    };

PastAbility _$PastAbilityFromJson(Map json) =>
    $checkedCreate('PastAbility', json, ($checkedConvert) {
      final val = PastAbility(
        abilities: $checkedConvert(
          'abilities',
          (v) => (v as List<dynamic>)
              .map((e) => Ability.fromJson(Map<String, dynamic>.from(e as Map)))
              .toList(),
        ),
        generation: $checkedConvert(
          'generation',
          (v) => Species.fromJson(Map<String, dynamic>.from(v as Map)),
        ),
      );
      return val;
    });

Map<String, dynamic> _$PastAbilityToJson(PastAbility instance) =>
    <String, dynamic>{
      'abilities': instance.abilities.map((e) => e.toJson()).toList(),
      'generation': instance.generation.toJson(),
    };

PastStat _$PastStatFromJson(Map json) =>
    $checkedCreate('PastStat', json, ($checkedConvert) {
      final val = PastStat(
        generation: $checkedConvert(
          'generation',
          (v) => Species.fromJson(Map<String, dynamic>.from(v as Map)),
        ),
        stats: $checkedConvert(
          'stats',
          (v) => (v as List<dynamic>)
              .map((e) => Stat.fromJson(Map<String, dynamic>.from(e as Map)))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$PastStatToJson(PastStat instance) => <String, dynamic>{
  'generation': instance.generation.toJson(),
  'stats': instance.stats.map((e) => e.toJson()).toList(),
};

Stat _$StatFromJson(Map json) =>
    $checkedCreate('Stat', json, ($checkedConvert) {
      final val = Stat(
        baseStat: $checkedConvert('base_stat', (v) => (v as num).toInt()),
        effort: $checkedConvert('effort', (v) => (v as num).toInt()),
        stat: $checkedConvert(
          'stat',
          (v) => Species.fromJson(Map<String, dynamic>.from(v as Map)),
        ),
      );
      return val;
    }, fieldKeyMap: const {'baseStat': 'base_stat'});

Map<String, dynamic> _$StatToJson(Stat instance) => <String, dynamic>{
  'base_stat': instance.baseStat,
  'effort': instance.effort,
  'stat': instance.stat.toJson(),
};

GenerationV _$GenerationVFromJson(Map json) =>
    $checkedCreate('GenerationV', json, ($checkedConvert) {
      final val = GenerationV(
        blackWhite: $checkedConvert(
          'black-white',
          (v) => Sprites.fromJson(Map<String, dynamic>.from(v as Map)),
        ),
      );
      return val;
    }, fieldKeyMap: const {'blackWhite': 'black-white'});

Map<String, dynamic> _$GenerationVToJson(GenerationV instance) =>
    <String, dynamic>{'black-white': instance.blackWhite.toJson()};

GenerationIv _$GenerationIvFromJson(Map json) => $checkedCreate(
  'GenerationIv',
  json,
  ($checkedConvert) {
    final val = GenerationIv(
      diamondPearl: $checkedConvert(
        'diamond-pearl',
        (v) => Sprites.fromJson(Map<String, dynamic>.from(v as Map)),
      ),
      heartgoldSoulsilver: $checkedConvert(
        'heartgold-soulsilver',
        (v) => Sprites.fromJson(Map<String, dynamic>.from(v as Map)),
      ),
      platinum: $checkedConvert(
        'platinum',
        (v) => Sprites.fromJson(Map<String, dynamic>.from(v as Map)),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'diamondPearl': 'diamond-pearl',
    'heartgoldSoulsilver': 'heartgold-soulsilver',
  },
);

Map<String, dynamic> _$GenerationIvToJson(GenerationIv instance) =>
    <String, dynamic>{
      'diamond-pearl': instance.diamondPearl.toJson(),
      'heartgold-soulsilver': instance.heartgoldSoulsilver.toJson(),
      'platinum': instance.platinum.toJson(),
    };

Versions _$VersionsFromJson(Map json) => $checkedCreate(
  'Versions',
  json,
  ($checkedConvert) {
    final val = Versions(
      generationI: $checkedConvert(
        'generation-i',
        (v) => GenerationI.fromJson(Map<String, dynamic>.from(v as Map)),
      ),
      generationIi: $checkedConvert(
        'generation-ii',
        (v) => GenerationIi.fromJson(Map<String, dynamic>.from(v as Map)),
      ),
      generationIii: $checkedConvert(
        'generation-iii',
        (v) => GenerationIii.fromJson(Map<String, dynamic>.from(v as Map)),
      ),
      generationIv: $checkedConvert(
        'generation-iv',
        (v) => GenerationIv.fromJson(Map<String, dynamic>.from(v as Map)),
      ),
      generationIx: $checkedConvert(
        'generation-ix',
        (v) => GenerationIx.fromJson(Map<String, dynamic>.from(v as Map)),
      ),
      generationV: $checkedConvert(
        'generation-v',
        (v) => GenerationV.fromJson(Map<String, dynamic>.from(v as Map)),
      ),
      generationVi: $checkedConvert(
        'generation-vi',
        (v) => (v as Map).map(
          (k, e) => MapEntry(
            k as String,
            Home.fromJson(Map<String, dynamic>.from(e as Map)),
          ),
        ),
      ),
      generationVii: $checkedConvert(
        'generation-vii',
        (v) => GenerationVii.fromJson(Map<String, dynamic>.from(v as Map)),
      ),
      generationViii: $checkedConvert(
        'generation-viii',
        (v) => GenerationViii.fromJson(Map<String, dynamic>.from(v as Map)),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'generationI': 'generation-i',
    'generationIi': 'generation-ii',
    'generationIii': 'generation-iii',
    'generationIv': 'generation-iv',
    'generationIx': 'generation-ix',
    'generationV': 'generation-v',
    'generationVi': 'generation-vi',
    'generationVii': 'generation-vii',
    'generationViii': 'generation-viii',
  },
);

Map<String, dynamic> _$VersionsToJson(Versions instance) => <String, dynamic>{
  'generation-i': instance.generationI.toJson(),
  'generation-ii': instance.generationIi.toJson(),
  'generation-iii': instance.generationIii.toJson(),
  'generation-iv': instance.generationIv.toJson(),
  'generation-ix': instance.generationIx.toJson(),
  'generation-v': instance.generationV.toJson(),
  'generation-vi': instance.generationVi.map((k, e) => MapEntry(k, e.toJson())),
  'generation-vii': instance.generationVii.toJson(),
  'generation-viii': instance.generationViii.toJson(),
};

Other _$OtherFromJson(Map json) => $checkedCreate(
  'Other',
  json,
  ($checkedConvert) {
    final val = Other(
      dreamWorld: $checkedConvert(
        'dream_world',
        (v) => DreamWorld.fromJson(Map<String, dynamic>.from(v as Map)),
      ),
      home: $checkedConvert(
        'home',
        (v) => Home.fromJson(Map<String, dynamic>.from(v as Map)),
      ),
      officialArtwork: $checkedConvert(
        'official-artwork',
        (v) => OfficialArtwork.fromJson(Map<String, dynamic>.from(v as Map)),
      ),
      showdown: $checkedConvert(
        'showdown',
        (v) => Sprites.fromJson(Map<String, dynamic>.from(v as Map)),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'dreamWorld': 'dream_world',
    'officialArtwork': 'official-artwork',
  },
);

Map<String, dynamic> _$OtherToJson(Other instance) => <String, dynamic>{
  'dream_world': instance.dreamWorld.toJson(),
  'home': instance.home.toJson(),
  'official-artwork': instance.officialArtwork.toJson(),
  'showdown': instance.showdown.toJson(),
};

Sprites _$SpritesFromJson(Map json) => $checkedCreate(
  'Sprites',
  json,
  ($checkedConvert) {
    final val = Sprites(
      backDefault: $checkedConvert('back_default', (v) => v as String?),
      backFemale: $checkedConvert('back_female', (v) => v as String?),
      backShiny: $checkedConvert('back_shiny', (v) => v as String?),
      backShinyFemale: $checkedConvert(
        'back_shiny_female',
        (v) => v as String?,
      ),
      frontDefault: $checkedConvert('front_default', (v) => v as String?),
      frontFemale: $checkedConvert('front_female', (v) => v as String?),
      frontShiny: $checkedConvert('front_shiny', (v) => v as String?),
      frontShinyFemale: $checkedConvert(
        'front_shiny_female',
        (v) => v as String?,
      ),
      other: $checkedConvert(
        'other',
        (v) => v == null
            ? null
            : Other.fromJson(Map<String, dynamic>.from(v as Map)),
      ),
      versions: $checkedConvert(
        'versions',
        (v) => v == null
            ? null
            : Versions.fromJson(Map<String, dynamic>.from(v as Map)),
      ),
      animated: $checkedConvert(
        'animated',
        (v) => v == null
            ? null
            : Sprites.fromJson(Map<String, dynamic>.from(v as Map)),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'backDefault': 'back_default',
    'backFemale': 'back_female',
    'backShiny': 'back_shiny',
    'backShinyFemale': 'back_shiny_female',
    'frontDefault': 'front_default',
    'frontFemale': 'front_female',
    'frontShiny': 'front_shiny',
    'frontShinyFemale': 'front_shiny_female',
  },
);

Map<String, dynamic> _$SpritesToJson(Sprites instance) => <String, dynamic>{
  'back_default': instance.backDefault,
  'back_female': instance.backFemale,
  'back_shiny': instance.backShiny,
  'back_shiny_female': instance.backShinyFemale,
  'front_default': instance.frontDefault,
  'front_female': instance.frontFemale,
  'front_shiny': instance.frontShiny,
  'front_shiny_female': instance.frontShinyFemale,
  'other': instance.other?.toJson(),
  'versions': instance.versions?.toJson(),
  'animated': instance.animated?.toJson(),
};

GenerationI _$GenerationIFromJson(Map json) =>
    $checkedCreate('GenerationI', json, ($checkedConvert) {
      final val = GenerationI(
        redBlue: $checkedConvert(
          'red-blue',
          (v) => RedBlue.fromJson(Map<String, dynamic>.from(v as Map)),
        ),
        yellow: $checkedConvert(
          'yellow',
          (v) => RedBlue.fromJson(Map<String, dynamic>.from(v as Map)),
        ),
      );
      return val;
    }, fieldKeyMap: const {'redBlue': 'red-blue'});

Map<String, dynamic> _$GenerationIToJson(GenerationI instance) =>
    <String, dynamic>{
      'red-blue': instance.redBlue.toJson(),
      'yellow': instance.yellow.toJson(),
    };

RedBlue _$RedBlueFromJson(Map json) => $checkedCreate(
  'RedBlue',
  json,
  ($checkedConvert) {
    final val = RedBlue(
      backDefault: $checkedConvert('back_default', (v) => v as String?),
      backGray: $checkedConvert('back_gray', (v) => v as String?),
      backTransparent: $checkedConvert('back_transparent', (v) => v as String?),
      frontDefault: $checkedConvert('front_default', (v) => v as String?),
      frontGray: $checkedConvert('front_gray', (v) => v as String?),
      frontTransparent: $checkedConvert(
        'front_transparent',
        (v) => v as String?,
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'backDefault': 'back_default',
    'backGray': 'back_gray',
    'backTransparent': 'back_transparent',
    'frontDefault': 'front_default',
    'frontGray': 'front_gray',
    'frontTransparent': 'front_transparent',
  },
);

Map<String, dynamic> _$RedBlueToJson(RedBlue instance) => <String, dynamic>{
  'back_default': instance.backDefault,
  'back_gray': instance.backGray,
  'back_transparent': instance.backTransparent,
  'front_default': instance.frontDefault,
  'front_gray': instance.frontGray,
  'front_transparent': instance.frontTransparent,
};

GenerationIi _$GenerationIiFromJson(Map json) =>
    $checkedCreate('GenerationIi', json, ($checkedConvert) {
      final val = GenerationIi(
        crystal: $checkedConvert(
          'crystal',
          (v) => Crystal.fromJson(Map<String, dynamic>.from(v as Map)),
        ),
        gold: $checkedConvert(
          'gold',
          (v) => Gold.fromJson(Map<String, dynamic>.from(v as Map)),
        ),
        silver: $checkedConvert(
          'silver',
          (v) => Gold.fromJson(Map<String, dynamic>.from(v as Map)),
        ),
      );
      return val;
    });

Map<String, dynamic> _$GenerationIiToJson(GenerationIi instance) =>
    <String, dynamic>{
      'crystal': instance.crystal.toJson(),
      'gold': instance.gold.toJson(),
      'silver': instance.silver.toJson(),
    };

Crystal _$CrystalFromJson(Map json) => $checkedCreate(
  'Crystal',
  json,
  ($checkedConvert) {
    final val = Crystal(
      backDefault: $checkedConvert('back_default', (v) => v as String?),
      backShiny: $checkedConvert('back_shiny', (v) => v as String?),
      backShinyTransparent: $checkedConvert(
        'back_shiny_transparent',
        (v) => v as String?,
      ),
      backTransparent: $checkedConvert('back_transparent', (v) => v as String?),
      frontDefault: $checkedConvert('front_default', (v) => v as String?),
      frontShiny: $checkedConvert('front_shiny', (v) => v as String?),
      frontShinyTransparent: $checkedConvert(
        'front_shiny_transparent',
        (v) => v as String?,
      ),
      frontTransparent: $checkedConvert(
        'front_transparent',
        (v) => v as String?,
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'backDefault': 'back_default',
    'backShiny': 'back_shiny',
    'backShinyTransparent': 'back_shiny_transparent',
    'backTransparent': 'back_transparent',
    'frontDefault': 'front_default',
    'frontShiny': 'front_shiny',
    'frontShinyTransparent': 'front_shiny_transparent',
    'frontTransparent': 'front_transparent',
  },
);

Map<String, dynamic> _$CrystalToJson(Crystal instance) => <String, dynamic>{
  'back_default': instance.backDefault,
  'back_shiny': instance.backShiny,
  'back_shiny_transparent': instance.backShinyTransparent,
  'back_transparent': instance.backTransparent,
  'front_default': instance.frontDefault,
  'front_shiny': instance.frontShiny,
  'front_shiny_transparent': instance.frontShinyTransparent,
  'front_transparent': instance.frontTransparent,
};

Gold _$GoldFromJson(Map json) => $checkedCreate(
  'Gold',
  json,
  ($checkedConvert) {
    final val = Gold(
      backDefault: $checkedConvert('back_default', (v) => v as String?),
      backShiny: $checkedConvert('back_shiny', (v) => v as String?),
      frontDefault: $checkedConvert('front_default', (v) => v as String?),
      frontShiny: $checkedConvert('front_shiny', (v) => v as String?),
      frontTransparent: $checkedConvert(
        'front_transparent',
        (v) => v as String?,
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'backDefault': 'back_default',
    'backShiny': 'back_shiny',
    'frontDefault': 'front_default',
    'frontShiny': 'front_shiny',
    'frontTransparent': 'front_transparent',
  },
);

Map<String, dynamic> _$GoldToJson(Gold instance) => <String, dynamic>{
  'back_default': instance.backDefault,
  'back_shiny': instance.backShiny,
  'front_default': instance.frontDefault,
  'front_shiny': instance.frontShiny,
  'front_transparent': instance.frontTransparent,
};

GenerationIii _$GenerationIiiFromJson(Map json) => $checkedCreate(
  'GenerationIii',
  json,
  ($checkedConvert) {
    final val = GenerationIii(
      emerald: $checkedConvert(
        'emerald',
        (v) => OfficialArtwork.fromJson(Map<String, dynamic>.from(v as Map)),
      ),
      fireredLeafgreen: $checkedConvert(
        'firered-leafgreen',
        (v) => Gold.fromJson(Map<String, dynamic>.from(v as Map)),
      ),
      rubySapphire: $checkedConvert(
        'ruby-sapphire',
        (v) => Gold.fromJson(Map<String, dynamic>.from(v as Map)),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'fireredLeafgreen': 'firered-leafgreen',
    'rubySapphire': 'ruby-sapphire',
  },
);

Map<String, dynamic> _$GenerationIiiToJson(GenerationIii instance) =>
    <String, dynamic>{
      'emerald': instance.emerald.toJson(),
      'firered-leafgreen': instance.fireredLeafgreen.toJson(),
      'ruby-sapphire': instance.rubySapphire.toJson(),
    };

OfficialArtwork _$OfficialArtworkFromJson(Map json) => $checkedCreate(
  'OfficialArtwork',
  json,
  ($checkedConvert) {
    final val = OfficialArtwork(
      frontDefault: $checkedConvert('front_default', (v) => v as String?),
      frontShiny: $checkedConvert('front_shiny', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'frontDefault': 'front_default',
    'frontShiny': 'front_shiny',
  },
);

Map<String, dynamic> _$OfficialArtworkToJson(OfficialArtwork instance) =>
    <String, dynamic>{
      'front_default': instance.frontDefault,
      'front_shiny': instance.frontShiny,
    };

GenerationIx _$GenerationIxFromJson(Map json) =>
    $checkedCreate('GenerationIx', json, ($checkedConvert) {
      final val = GenerationIx(
        scarletViolet: $checkedConvert(
          'scarlet-violet',
          (v) => DreamWorld.fromJson(Map<String, dynamic>.from(v as Map)),
        ),
      );
      return val;
    }, fieldKeyMap: const {'scarletViolet': 'scarlet-violet'});

Map<String, dynamic> _$GenerationIxToJson(GenerationIx instance) =>
    <String, dynamic>{'scarlet-violet': instance.scarletViolet.toJson()};

DreamWorld _$DreamWorldFromJson(Map json) => $checkedCreate(
  'DreamWorld',
  json,
  ($checkedConvert) {
    final val = DreamWorld(
      frontDefault: $checkedConvert('front_default', (v) => v as String?),
      frontFemale: $checkedConvert('front_female', (v) => v),
    );
    return val;
  },
  fieldKeyMap: const {
    'frontDefault': 'front_default',
    'frontFemale': 'front_female',
  },
);

Map<String, dynamic> _$DreamWorldToJson(DreamWorld instance) =>
    <String, dynamic>{
      'front_default': instance.frontDefault,
      'front_female': instance.frontFemale,
    };

Home _$HomeFromJson(Map json) => $checkedCreate(
  'Home',
  json,
  ($checkedConvert) {
    final val = Home(
      frontDefault: $checkedConvert('front_default', (v) => v as String?),
      frontFemale: $checkedConvert('front_female', (v) => v),
      frontShiny: $checkedConvert('front_shiny', (v) => v as String?),
      frontShinyFemale: $checkedConvert('front_shiny_female', (v) => v),
    );
    return val;
  },
  fieldKeyMap: const {
    'frontDefault': 'front_default',
    'frontFemale': 'front_female',
    'frontShiny': 'front_shiny',
    'frontShinyFemale': 'front_shiny_female',
  },
);

Map<String, dynamic> _$HomeToJson(Home instance) => <String, dynamic>{
  'front_default': instance.frontDefault,
  'front_female': instance.frontFemale,
  'front_shiny': instance.frontShiny,
  'front_shiny_female': instance.frontShinyFemale,
};

GenerationVii _$GenerationViiFromJson(Map json) => $checkedCreate(
  'GenerationVii',
  json,
  ($checkedConvert) {
    final val = GenerationVii(
      icons: $checkedConvert(
        'icons',
        (v) => DreamWorld.fromJson(Map<String, dynamic>.from(v as Map)),
      ),
      ultraSunUltraMoon: $checkedConvert(
        'ultra-sun-ultra-moon',
        (v) => Home.fromJson(Map<String, dynamic>.from(v as Map)),
      ),
    );
    return val;
  },
  fieldKeyMap: const {'ultraSunUltraMoon': 'ultra-sun-ultra-moon'},
);

Map<String, dynamic> _$GenerationViiToJson(GenerationVii instance) =>
    <String, dynamic>{
      'icons': instance.icons.toJson(),
      'ultra-sun-ultra-moon': instance.ultraSunUltraMoon.toJson(),
    };

GenerationViii _$GenerationViiiFromJson(Map json) => $checkedCreate(
  'GenerationViii',
  json,
  ($checkedConvert) {
    final val = GenerationViii(
      brilliantDiamondShiningPearl: $checkedConvert(
        'brilliant-diamond-shining-pearl',
        (v) => DreamWorld.fromJson(Map<String, dynamic>.from(v as Map)),
      ),
      icons: $checkedConvert(
        'icons',
        (v) => DreamWorld.fromJson(Map<String, dynamic>.from(v as Map)),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'brilliantDiamondShiningPearl': 'brilliant-diamond-shining-pearl',
  },
);

Map<String, dynamic> _$GenerationViiiToJson(GenerationViii instance) =>
    <String, dynamic>{
      'brilliant-diamond-shining-pearl': instance.brilliantDiamondShiningPearl
          .toJson(),
      'icons': instance.icons.toJson(),
    };
