import 'package:freezed_annotation/freezed_annotation.dart';

part 'pokemon.g.dart';
part 'pokemon.freezed.dart';

/// {@template pokemon}
/// Pokemon Entity.
/// {@endtemplate}
@immutable
@freezed
sealed class Pokemon with _$Pokemon {
  /// {@macro pokemon}
  const factory Pokemon({
    required String name,
    required String id,
    required String imageUrl,
  }) = _Pokemon;

  /// {@macro pokemon}
  /// JSON constructor
  factory Pokemon.fromJson(Map<String, dynamic> json) =>
      _$PokemonFromJson(json);
}
