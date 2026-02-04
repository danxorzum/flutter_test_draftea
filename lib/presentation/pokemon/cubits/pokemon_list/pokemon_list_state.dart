part of 'pokemon_list_cubit.dart';

enum PokemonListError {
  cannotFetchPokemons,
}

@immutable
final class PokemonListState {
  const PokemonListState({
    this.pokemons = const [],
    this.isLoading = false,
    this.error,
  });

  final List<Pokemon> pokemons;
  final bool isLoading;
  final PokemonListError? error;

  PokemonListState copyWith({
    List<Pokemon>? pokemons,
    bool? isLoading,
    PokemonListError? error,
    bool clearError = false,
  }) {
    return PokemonListState(
      pokemons: pokemons ?? this.pokemons,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is PokemonListState &&
        listEquals(other.pokemons, pokemons) &&
        other.isLoading == isLoading &&
        other.error == error;
  }

  @override
  int get hashCode => pokemons.hashCode ^ isLoading.hashCode ^ error.hashCode;
}
