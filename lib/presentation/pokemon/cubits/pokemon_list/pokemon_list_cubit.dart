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
}
