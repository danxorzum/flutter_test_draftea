import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:pokemon_test/presentation/pokemon/cubits/cubits.dart';
import 'package:very_good_infinite_list/very_good_infinite_list.dart';

class PokemonsListView extends StatelessWidget {
  const PokemonsListView({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<PokemonListCubit>();
    final state = cubit.state;
    return Column(
      children: [
        Expanded(
          child: InfiniteList(
            onFetchData: cubit.fetchPokemons,
            itemCount: state.pokemons.length,
            isLoading: state.isLoading,
            emptyBuilder: (_) => const Center(
              child: Text('No pokemons'),
            ),
            itemBuilder: (context, index) {
              final pokemon = state.pokemons[index];
              return ListTile(
                key: ValueKey(pokemon.id),
                leading: Hero(
                  tag: pokemon.id,
                  child: CachedNetworkImage(
                    cacheKey: pokemon.id,
                    placeholder: (context, url) =>
                        const CircularProgressIndicator(),
                    imageUrl: pokemon.imageUrl,
                  ),
                ),
                title: Text(pokemon.name),
                trailing: Text(pokemon.id),
                onTap: () => context.go(
                  '/pokemon/${pokemon.id}',
                  extra: pokemon.imageUrl,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
