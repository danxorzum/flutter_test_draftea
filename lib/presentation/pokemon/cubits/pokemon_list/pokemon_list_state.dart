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
    this.selectedPokemonId,
    this.scrollOffset = 0,
  });

  final List<Pokemon> pokemons;
  final bool isLoading;
  final PokemonListError? error;
  final String? selectedPokemonId;
  final double scrollOffset;

  PokemonListState copyWith({
    List<Pokemon>? pokemons,
    bool? isLoading,
    PokemonListError? error,
    bool clearError = false,
    String? selectedPokemonId,
    bool clearSelectedPokemonId = false,
    double? scrollOffset,
  }) {
    return PokemonListState(
      pokemons: pokemons ?? this.pokemons,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
      selectedPokemonId: clearSelectedPokemonId
          ? null
          : (selectedPokemonId ?? this.selectedPokemonId),
      scrollOffset: scrollOffset ?? this.scrollOffset,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is PokemonListState &&
        listEquals(other.pokemons, pokemons) &&
        other.isLoading == isLoading &&
        other.error == error &&
        other.selectedPokemonId == selectedPokemonId &&
        other.scrollOffset == scrollOffset;
  }

  @override
  int get hashCode =>
      pokemons.hashCode ^
      isLoading.hashCode ^
      error.hashCode ^
      selectedPokemonId.hashCode ^
      scrollOffset.hashCode;
}
