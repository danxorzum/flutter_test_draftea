//Generated code
// ignore_for_file: public_member_api_docs

/// {@template pokemons_response}
/// Response model for the list of pokemons.
/// {@endtemplate}
library;

import 'package:json_annotation/json_annotation.dart';

part 'pokemons_response.g.dart';

@JsonSerializable()
class PokemonsResponse {
  /// {@macro pokemons_response}
  const PokemonsResponse({
    required this.count,
    required this.next,
    required this.previous,
    required this.results,
  });

  /// Creates a [PokemonsResponse] from JSON.
  factory PokemonsResponse.fromJson(Map<String, dynamic> json) =>
      _$PokemonsResponseFromJson(json);

  final int count;
  final String next;
  final dynamic previous;
  final List<Result> results;

  Map<String, dynamic> toJson() => _$PokemonsResponseToJson(this);
}

@JsonSerializable()
class Result {
  const Result({
    required this.name,
    required this.url,
  });

  /// Creates a [Result] from JSON.
  factory Result.fromJson(Map<String, dynamic> json) => _$ResultFromJson(json);

  final String name;
  final String url;

  Map<String, dynamic> toJson() => _$ResultToJson(this);
}
