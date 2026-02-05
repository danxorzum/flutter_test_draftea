import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:pokemon_test/l10n/l10n.dart';
import 'package:pokemon_test/presentation/pokemon/cubits/cubits.dart';
import 'package:pokemon_test/presentation/pokemon/views/expanded/split_view.dart';
import 'package:pokemon_test/presentation/pokemon/widgets/widgets.dart';
import 'package:pokemon_test/router/app_routes.dart';
import 'package:pokemon_test/widgets/extensions/extensions.dart';
import 'package:pokemon_test/widgets/painters/pokeball_painter.dart';

class PokemonsExpandedView extends StatelessWidget {
  const PokemonsExpandedView({super.key});

  void _errorListener(BuildContext context, PokemonListState state) {
    if (state.error == null) return;
    final message = switch (state.error!) {
      PokemonListError.cannotFetchPokemons =>
        context.words.pokemonsListErrorCannotFetchPokemons,
    };
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<PokemonListCubit>();
    return BlocListener<PokemonListCubit, PokemonListState>(
      listenWhen: (previous, current) => previous.error != current.error,
      listener: _errorListener,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (cubit.state.isLoading)
            const SizedBox(
              height: 10,
              child: Center(
                child: LinearProgressIndicator(),
              ),
            ),
          Expanded(
            child: SplitView(
              rightFlex: 7,
              leftFlex: 5,
              left: const _LeftView(),
              right: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: CustomPaint(
                    painter: PokeballPainter(),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: 250,
                        maxHeight: 250,
                      ),
                      child: const SizedBox.expand(),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LeftView extends StatelessWidget {
  const _LeftView();

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<PokemonListCubit>();
    final words = context.words;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          words.pokemonListAppBarTitle,
          style: context.textTheme.headlineSmall?.copyWith(
            color: context.primaryColor,
            fontWeight: FontWeight.w600,
          ),
        ),
        Expanded(
          child: PokemonsList(
            onScroll: cubit.updateScrollOffset,
            onTap: (pokemon) => context.goNamed(
              AppRoutes.pokemonDetailRoute,
              pathParameters: {'id': pokemon.id},
              extra: pokemon.imageUrl,
            ),
            onFetch: cubit.fetchPokemons,
            isLoading: cubit.state.isLoading,
            pokemons: cubit.state.pokemons,
            selectedPokemonId: cubit.state.selectedPokemonId,
            updateScrollOffset: cubit.state.scrollOffset,
          ),
        ),
      ],
    );
  }
}
