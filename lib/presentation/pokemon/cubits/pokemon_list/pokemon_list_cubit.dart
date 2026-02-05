import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:domain/domain.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';

part 'pokemon_list_state.dart';

class PokemonListCubit extends Cubit<PokemonListState> {
  PokemonListCubit()
    : _getPokemons = GetPokemons(GetIt.I.get<PokemonsRepository>()),
      _paginator = const Paginator(),
      super(const PokemonListState());

  final GetPokemons _getPokemons;
  Paginator _paginator;

  Future<void> fetchPokemons() async {
    emit(state.copyWith(isLoading: true, clearError: true));

    // TODO: Remove this - Testing SnackBar
    unawaited(
      Future.delayed(const Duration(seconds: 4)).then((_) {
        emit(state.copyWith(error: PokemonListError.cannotFetchPokemons));
      }),
    );
    // END Testing

    final result = await _getPokemons.call(paginator: _paginator);

    result.fold(
      onSuccess: (data) {
        _paginator = data.paginator;
        emit(
          state.copyWith(
            pokemons: [...state.pokemons, ...data.pokemons],
            isLoading: false,
          ),
        );
      },
      onError: (_) => emit(
        state.copyWith(
          isLoading: false,
          error: PokemonListError.cannotFetchPokemons,
        ),
      ),
    );
  }

  /// Selects a pokemon by ID.
  /// When a pokemon is selected in split-view layout, its Hero in the list
  /// should be hidden to avoid duplicate Hero tags.
  void selectPokemon(String id) {
    emit(state.copyWith(selectedPokemonId: id));
  }

  /// Clears the selected pokemon.
  /// Called when navigating back to the list.
  void clearSelection() {
    emit(state.copyWith(clearSelectedPokemonId: true));
  }

  /// Updates the scroll offset for position restoration.
  void updateScrollOffset(double offset) {
    emit(state.copyWith(scrollOffset: offset));
  }
}
