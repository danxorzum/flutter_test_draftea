import 'package:domain/src/enums/enums.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'pokemon_detailed.freezed.dart';
part 'pokemon_detailed.g.dart';

/// {@template pokemon_detailed}
/// Pokemon Detailed Entity.
///
/// Contains the detailed information of a pokemon.
/// {@endtemplate}
@freezed
sealed class PokemonDetailed with _$PokemonDetailed {
  /// {@macro pokemon_detailed}
  const factory PokemonDetailed({
    required String name,
    required String id,
    required int height,
    required List<String> imagesUrls,
    required int weight,
    required List<PokemonType> types,
  }) = _PokemonDetailed;

  /// {@macro pokemon_detailed}
  /// JSON constructor
  factory PokemonDetailed.fromJson(Map<String, dynamic> json) =>
      _$PokemonDetailedFromJson(json);
}
