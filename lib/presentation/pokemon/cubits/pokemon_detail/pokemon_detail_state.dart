part of 'pokemon_detail_cubit.dart';

enum PokemonDetailError {
  notFound,

  cannotFetch,
}

@immutable
sealed class PokemonDetailState {
  const PokemonDetailState();
}

@immutable
final class PokemonDetailLoadingState extends PokemonDetailState {
  const PokemonDetailLoadingState();
}

@immutable
final class PokemonDetailSuccessState extends PokemonDetailState {
  const PokemonDetailSuccessState(this.pokemon);

  final PokemonDetailed pokemon;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is PokemonDetailSuccessState && other.pokemon == pokemon;
  }

  @override
  int get hashCode => pokemon.hashCode;
}

@immutable
final class PokemonDetailErrorState extends PokemonDetailState {
  const PokemonDetailErrorState(this.error);

  final PokemonDetailError error;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is PokemonDetailErrorState && other.error == error;
  }

  @override
  int get hashCode => error.hashCode;
}
