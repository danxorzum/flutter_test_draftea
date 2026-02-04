part of 'pokemon_detail_cubit.dart';

/// Status for the Pokemon detail state.
enum PokemonDetailStatus {
  /// Initial state.
  initial,

  /// Loading state.
  loading,

  /// Success state.
  success,

  /// Error state.
  error,
}

/// Errors that can occur in the Pokemon detail state.
enum PokemonDetailError {
  /// Pokemon not found.
  notFound,

  /// Cannot fetch the pokemon.
  cannotFetch,
}

/// {@template pokemon_detail_state}
/// State for the Pokemon detail cubit.
/// {@endtemplate}
@immutable
class PokemonDetailState {
  /// {@macro pokemon_detail_state}
  const PokemonDetailState({
    this.status = PokemonDetailStatus.initial,
    this.pokemon,
    this.error,
  });

  /// Current status of the state.
  final PokemonDetailStatus status;

  /// The detailed pokemon data.
  final PokemonDetailed? pokemon;

  /// Error if any occurred.
  final PokemonDetailError? error;

  /// Creates a copy of this state with the given fields replaced.
  PokemonDetailState copyWith({
    PokemonDetailStatus? status,
    PokemonDetailed? pokemon,
    PokemonDetailError? error,
    bool clearError = false,
  }) {
    return PokemonDetailState(
      status: status ?? this.status,
      pokemon: pokemon ?? this.pokemon,
      error: clearError ? null : error ?? this.error,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is PokemonDetailState &&
        other.status == status &&
        other.pokemon == pokemon &&
        other.error == error;
  }

  @override
  int get hashCode => Object.hash(status, pokemon, error);
}
