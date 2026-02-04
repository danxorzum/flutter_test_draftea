//Generated code
// ignore_for_file: public_member_api_docs

import 'package:json_annotation/json_annotation.dart';

part 'detailed_pokemon_response.g.dart';

/// {@template pokemon_response}
/// A response model for the Pokemon API.
/// {@endtemplate}
@JsonSerializable()
class DetailedPokemonResponse {
  /// {@macro pokemon_response}
  const DetailedPokemonResponse({
    required this.abilities,
    required this.baseExperience,
    required this.cries,
    required this.forms,
    required this.gameIndices,
    required this.height,
    required this.heldItems,
    required this.id,
    required this.isDefault,
    required this.locationAreaEncounters,
    required this.moves,
    required this.name,
    required this.order,
    required this.pastAbilities,
    required this.pastStats,
    required this.pastTypes,
    required this.species,
    required this.sprites,
    required this.stats,
    required this.types,
    required this.weight,
  });

  factory DetailedPokemonResponse.fromJson(Map<String, dynamic> json) =>
      _$DetailedPokemonResponseFromJson(json);

  final List<Ability> abilities;
  final int baseExperience;
  final Cries cries;
  final List<Species> forms;
  final List<GameIndex> gameIndices;
  final int height;
  final List<dynamic> heldItems;
  final int id;
  final bool isDefault;
  final String locationAreaEncounters;
  final List<Move> moves;
  final String name;
  final int order;
  final List<PastAbility> pastAbilities;
  final List<PastStat> pastStats;
  final List<dynamic> pastTypes;
  final Species species;
  final Sprites sprites;
  final List<Stat> stats;
  final List<PokemonTypeResponse> types;
  final int weight;

  Map<String, dynamic> toJson() => _$DetailedPokemonResponseToJson(this);
}

@JsonSerializable()
class PokemonTypeResponse {
  const PokemonTypeResponse({
    required this.slot,
    required this.type,
  });

  factory PokemonTypeResponse.fromJson(Map<String, dynamic> json) =>
      _$PokemonTypeResponseFromJson(json);

  final int slot;
  final Species type;

  Map<String, dynamic> toJson() => _$PokemonTypeResponseToJson(this);
}

@JsonSerializable()
class Ability {
  const Ability({
    required this.ability,
    required this.isHidden,
    required this.slot,
  });

  factory Ability.fromJson(Map<String, dynamic> json) =>
      _$AbilityFromJson(json);

  final Species? ability;
  final bool isHidden;
  final int slot;

  Map<String, dynamic> toJson() => _$AbilityToJson(this);
}

@JsonSerializable()
class Species {
  const Species({
    required this.name,
    required this.url,
  });

  factory Species.fromJson(Map<String, dynamic> json) =>
      _$SpeciesFromJson(json);

  final String name;
  final String url;

  Map<String, dynamic> toJson() => _$SpeciesToJson(this);
}

@JsonSerializable()
class Cries {
  const Cries({
    required this.latest,
    this.legacy,
  });

  factory Cries.fromJson(Map<String, dynamic> json) => _$CriesFromJson(json);

  final String latest;
  final String? legacy;

  Map<String, dynamic> toJson() => _$CriesToJson(this);
}

@JsonSerializable()
class GameIndex {
  const GameIndex({
    required this.gameIndex,
    required this.version,
  });

  factory GameIndex.fromJson(Map<String, dynamic> json) =>
      _$GameIndexFromJson(json);

  final int gameIndex;
  final Species version;

  Map<String, dynamic> toJson() => _$GameIndexToJson(this);
}

@JsonSerializable()
class Move {
  const Move({
    required this.move,
    required this.versionGroupDetails,
  });

  factory Move.fromJson(Map<String, dynamic> json) => _$MoveFromJson(json);

  final Species move;
  final List<VersionGroupDetail> versionGroupDetails;

  Map<String, dynamic> toJson() => _$MoveToJson(this);
}

@JsonSerializable()
class VersionGroupDetail {
  const VersionGroupDetail({
    required this.levelLearnedAt,
    required this.moveLearnMethod,
    required this.order,
    required this.versionGroup,
  });

  factory VersionGroupDetail.fromJson(Map<String, dynamic> json) =>
      _$VersionGroupDetailFromJson(json);

  final int levelLearnedAt;
  final Species moveLearnMethod;
  final int? order;
  final Species versionGroup;

  Map<String, dynamic> toJson() => _$VersionGroupDetailToJson(this);
}

@JsonSerializable()
class PastAbility {
  const PastAbility({
    required this.abilities,
    required this.generation,
  });

  factory PastAbility.fromJson(Map<String, dynamic> json) =>
      _$PastAbilityFromJson(json);

  final List<Ability> abilities;
  final Species generation;

  Map<String, dynamic> toJson() => _$PastAbilityToJson(this);
}

@JsonSerializable()
class PastStat {
  const PastStat({
    required this.generation,
    required this.stats,
  });

  factory PastStat.fromJson(Map<String, dynamic> json) =>
      _$PastStatFromJson(json);

  final Species generation;
  final List<Stat> stats;

  Map<String, dynamic> toJson() => _$PastStatToJson(this);
}

@JsonSerializable()
class Stat {
  const Stat({
    required this.baseStat,
    required this.effort,
    required this.stat,
  });

  factory Stat.fromJson(Map<String, dynamic> json) => _$StatFromJson(json);

  final int baseStat;
  final int effort;
  final Species stat;

  Map<String, dynamic> toJson() => _$StatToJson(this);
}

@JsonSerializable()
class GenerationV {
  const GenerationV({
    required this.blackWhite,
  });

  factory GenerationV.fromJson(Map<String, dynamic> json) =>
      _$GenerationVFromJson(json);

  @JsonKey(name: 'black-white')
  final Sprites blackWhite;

  Map<String, dynamic> toJson() => _$GenerationVToJson(this);
}

@JsonSerializable()
class GenerationIv {
  const GenerationIv({
    required this.diamondPearl,
    required this.heartgoldSoulsilver,
    required this.platinum,
  });

  factory GenerationIv.fromJson(Map<String, dynamic> json) =>
      _$GenerationIvFromJson(json);

  @JsonKey(name: 'diamond-pearl')
  final Sprites diamondPearl;
  @JsonKey(name: 'heartgold-soulsilver')
  final Sprites heartgoldSoulsilver;
  final Sprites platinum;

  Map<String, dynamic> toJson() => _$GenerationIvToJson(this);
}

@JsonSerializable()
class Versions {
  const Versions({
    required this.generationI,
    required this.generationIi,
    required this.generationIii,
    required this.generationIv,
    required this.generationIx,
    required this.generationV,
    required this.generationVi,
    required this.generationVii,
    required this.generationViii,
  });

  factory Versions.fromJson(Map<String, dynamic> json) =>
      _$VersionsFromJson(json);

  @JsonKey(name: 'generation-i')
  final GenerationI generationI;
  @JsonKey(name: 'generation-ii')
  final GenerationIi generationIi;
  @JsonKey(name: 'generation-iii')
  final GenerationIii generationIii;
  @JsonKey(name: 'generation-iv')
  final GenerationIv generationIv;
  @JsonKey(name: 'generation-ix')
  final GenerationIx generationIx;
  @JsonKey(name: 'generation-v')
  final GenerationV generationV;
  @JsonKey(name: 'generation-vi')
  final Map<String, Home> generationVi;
  @JsonKey(name: 'generation-vii')
  final GenerationVii generationVii;
  @JsonKey(name: 'generation-viii')
  final GenerationViii generationViii;

  Map<String, dynamic> toJson() => _$VersionsToJson(this);
}

@JsonSerializable()
class Other {
  const Other({
    required this.dreamWorld,
    required this.home,
    required this.officialArtwork,
    required this.showdown,
  });

  factory Other.fromJson(Map<String, dynamic> json) => _$OtherFromJson(json);

  @JsonKey(name: 'dream_world')
  final DreamWorld dreamWorld;
  final Home home;
  @JsonKey(name: 'official-artwork')
  final OfficialArtwork officialArtwork;
  final Sprites showdown;

  Map<String, dynamic> toJson() => _$OtherToJson(this);
}

@JsonSerializable()
class Sprites {
  const Sprites({
    this.backDefault,
    this.backFemale,
    this.backShiny,
    this.backShinyFemale,
    this.frontDefault,
    this.frontFemale,
    this.frontShiny,
    this.frontShinyFemale,
    this.other,
    this.versions,
    this.animated,
  });

  factory Sprites.fromJson(Map<String, dynamic> json) =>
      _$SpritesFromJson(json);

  final String? backDefault;
  final String? backFemale;
  final String? backShiny;
  final String? backShinyFemale;
  final String? frontDefault;
  final String? frontFemale;
  final String? frontShiny;
  final String? frontShinyFemale;
  final Other? other;
  final Versions? versions;
  final Sprites? animated;

  Map<String, dynamic> toJson() => _$SpritesToJson(this);
}

@JsonSerializable()
class GenerationI {
  const GenerationI({
    required this.redBlue,
    required this.yellow,
  });

  factory GenerationI.fromJson(Map<String, dynamic> json) =>
      _$GenerationIFromJson(json);

  @JsonKey(name: 'red-blue')
  final RedBlue redBlue;
  final RedBlue yellow;

  Map<String, dynamic> toJson() => _$GenerationIToJson(this);
}

@JsonSerializable()
class RedBlue {
  const RedBlue({
    this.backDefault,
    this.backGray,
    this.backTransparent,
    this.frontDefault,
    this.frontGray,
    this.frontTransparent,
  });

  factory RedBlue.fromJson(Map<String, dynamic> json) =>
      _$RedBlueFromJson(json);

  final String? backDefault;
  final String? backGray;
  final String? backTransparent;
  final String? frontDefault;
  final String? frontGray;
  final String? frontTransparent;

  Map<String, dynamic> toJson() => _$RedBlueToJson(this);
}

@JsonSerializable()
class GenerationIi {
  const GenerationIi({
    required this.crystal,
    required this.gold,
    required this.silver,
  });

  factory GenerationIi.fromJson(Map<String, dynamic> json) =>
      _$GenerationIiFromJson(json);

  final Crystal crystal;
  final Gold gold;
  final Gold silver;

  Map<String, dynamic> toJson() => _$GenerationIiToJson(this);
}

@JsonSerializable()
class Crystal {
  const Crystal({
    this.backDefault,
    this.backShiny,
    this.backShinyTransparent,
    this.backTransparent,
    this.frontDefault,
    this.frontShiny,
    this.frontShinyTransparent,
    this.frontTransparent,
  });

  factory Crystal.fromJson(Map<String, dynamic> json) =>
      _$CrystalFromJson(json);

  final String? backDefault;
  final String? backShiny;
  final String? backShinyTransparent;
  final String? backTransparent;
  final String? frontDefault;
  final String? frontShiny;
  final String? frontShinyTransparent;
  final String? frontTransparent;

  Map<String, dynamic> toJson() => _$CrystalToJson(this);
}

@JsonSerializable()
class Gold {
  const Gold({
    this.backDefault,
    this.backShiny,
    this.frontDefault,
    this.frontShiny,
    this.frontTransparent,
  });

  factory Gold.fromJson(Map<String, dynamic> json) => _$GoldFromJson(json);

  final String? backDefault;
  final String? backShiny;
  final String? frontDefault;
  final String? frontShiny;
  final String? frontTransparent;

  Map<String, dynamic> toJson() => _$GoldToJson(this);
}

@JsonSerializable()
class GenerationIii {
  const GenerationIii({
    required this.emerald,
    required this.fireredLeafgreen,
    required this.rubySapphire,
  });

  factory GenerationIii.fromJson(Map<String, dynamic> json) =>
      _$GenerationIiiFromJson(json);

  final OfficialArtwork emerald;
  @JsonKey(name: 'firered-leafgreen')
  final Gold fireredLeafgreen;
  @JsonKey(name: 'ruby-sapphire')
  final Gold rubySapphire;

  Map<String, dynamic> toJson() => _$GenerationIiiToJson(this);
}

@JsonSerializable()
class OfficialArtwork {
  const OfficialArtwork({
    this.frontDefault,
    this.frontShiny,
  });

  factory OfficialArtwork.fromJson(Map<String, dynamic> json) =>
      _$OfficialArtworkFromJson(json);

  final String? frontDefault;
  final String? frontShiny;

  Map<String, dynamic> toJson() => _$OfficialArtworkToJson(this);
}

@JsonSerializable()
class GenerationIx {
  const GenerationIx({
    required this.scarletViolet,
  });

  factory GenerationIx.fromJson(Map<String, dynamic> json) =>
      _$GenerationIxFromJson(json);

  @JsonKey(name: 'scarlet-violet')
  final DreamWorld scarletViolet;

  Map<String, dynamic> toJson() => _$GenerationIxToJson(this);
}

@JsonSerializable()
class DreamWorld {
  const DreamWorld({
    this.frontDefault,
    this.frontFemale,
  });

  factory DreamWorld.fromJson(Map<String, dynamic> json) =>
      _$DreamWorldFromJson(json);

  final String? frontDefault;
  final dynamic frontFemale;

  Map<String, dynamic> toJson() => _$DreamWorldToJson(this);
}

@JsonSerializable()
class Home {
  const Home({
    this.frontDefault,
    this.frontFemale,
    this.frontShiny,
    this.frontShinyFemale,
  });

  factory Home.fromJson(Map<String, dynamic> json) => _$HomeFromJson(json);

  final String? frontDefault;
  final dynamic frontFemale;
  final String? frontShiny;
  final dynamic frontShinyFemale;

  Map<String, dynamic> toJson() => _$HomeToJson(this);
}

@JsonSerializable()
class GenerationVii {
  const GenerationVii({
    required this.icons,
    required this.ultraSunUltraMoon,
  });

  factory GenerationVii.fromJson(Map<String, dynamic> json) =>
      _$GenerationViiFromJson(json);

  final DreamWorld icons;
  @JsonKey(name: 'ultra-sun-ultra-moon')
  final Home ultraSunUltraMoon;

  Map<String, dynamic> toJson() => _$GenerationViiToJson(this);
}

@JsonSerializable()
class GenerationViii {
  const GenerationViii({
    required this.brilliantDiamondShiningPearl,
    required this.icons,
  });

  factory GenerationViii.fromJson(Map<String, dynamic> json) =>
      _$GenerationViiiFromJson(json);

  @JsonKey(name: 'brilliant-diamond-shining-pearl')
  final DreamWorld brilliantDiamondShiningPearl;
  final DreamWorld icons;

  Map<String, dynamic> toJson() => _$GenerationViiiToJson(this);
}
