import 'package:bloc/bloc.dart';
import 'package:domain/domain.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';

part 'pokemon_detail_state.dart';

/// {@template pokemon_detail_cubit}
/// Cubit that manages the state for Pokemon detail view.
/// {@endtemplate}
class PokemonDetailCubit extends Cubit<PokemonDetailState> {
  /// {@macro pokemon_detail_cubit}
  PokemonDetailCubit({required String pokemonId})
    : _getPokemon = GetPokemon(GetIt.I.get<PokemonsRepository>()),
      _pokemonId = pokemonId,
      super(const PokemonDetailState());

  final GetPokemon _getPokemon;
  final String _pokemonId;

  /// Fetches the pokemon details by id.
  Future<void> fetchPokemonDetail() async {
    emit(state.copyWith(status: PokemonDetailStatus.loading, clearError: true));

    final result = await _getPokemon.byId(_pokemonId);

    result.fold(
      onSuccess: (pokemon) => emit(
        state.copyWith(
          status: PokemonDetailStatus.success,
          pokemon: pokemon,
        ),
      ),
      onError: (failure) => emit(
        state.copyWith(
          status: PokemonDetailStatus.error,
          error: switch (failure) {
            PokemonNotFound() => PokemonDetailError.notFound,
            CannotGetPokemon() => PokemonDetailError.cannotFetch,
          },
        ),
      ),
    );
  }
}
