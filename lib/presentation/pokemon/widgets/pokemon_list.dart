import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:pokemon_test/l10n/l10n.dart';
import 'package:pokemon_test/presentation/pokemon/widgets/pokemon_list_tile.dart';
import 'package:pokemon_test/widgets/extensions/context_x.dart';

import 'package:very_good_infinite_list/very_good_infinite_list.dart';

class PokemonsList extends StatefulWidget {
  const PokemonsList({
    required this.onScroll,
    required this.onTap,
    required this.onFetch,
    required this.isLoading,
    required this.pokemons,
    required this.selectedPokemonId,
    required this.updateScrollOffset,
    this.hasHero = true,
    super.key,
  });

  final void Function(double) onScroll;
  final void Function(Pokemon) onTap;
  final void Function() onFetch;
  final bool isLoading;
  final List<Pokemon> pokemons;
  final String? selectedPokemonId;
  final double updateScrollOffset;
  final bool hasHero;

  @override
  State<PokemonsList> createState() => _PokemonsListState();
}

class _PokemonsListState extends State<PokemonsList> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController(
      initialScrollOffset: widget.updateScrollOffset,
    );
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    widget.onScroll(_scrollController.offset);
  }

  // TODO(danxorzum): Remove this if not needed
  // void _syncScrollFromCubit(double offset) {
  //   // Only sync if the position is different (changed externally)
  //   if ((_scrollController.offset - offset).abs() > 1) {
  //     _isUpdatingFromCubit = true;
  //     WidgetsBinding.instance.addPostFrameCallback((_) {
  //       if (_scrollController.hasClients) {
  //         _scrollController.jumpTo(offset);
  //       }
  //       _isUpdatingFromCubit = false;
  //     });
  //   }
  // }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final words = context.words;
    return Column(
      children: [
        Expanded(
          child: InfiniteList(
            scrollController: _scrollController,
            key: const PageStorageKey('pokemon_list'),
            onFetchData: widget.onFetch,
            itemCount: widget.pokemons.length,
            isLoading: widget.isLoading,
            emptyBuilder: (_) => Center(
              child: Text(
                words.pokemonsListEmpty,
                style: context.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            itemBuilder: (context, index) {
              final pokemon = widget.pokemons[index];
              final isSelected = widget.selectedPokemonId == pokemon.id;

              return PokemonListTile(
                pokemon: pokemon,
                isSelected: isSelected,
                hasHero: widget.hasHero,
                onTap: () => widget.onTap(pokemon),
              );
            },
          ),
        ),
      ],
    );
  }
}
