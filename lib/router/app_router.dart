import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:pokemon_test/presentation/pokemon/cubits/cubits.dart';
import 'package:pokemon_test/presentation/pokemon/layouts/pokemon_responsive_layout.dart';
import 'package:pokemon_test/presentation/pokemon/views/views.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return BlocProvider(
          create: (context) => PokemonListCubit()..fetchPokemons(),
          child: child,
        );
      },
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const PokemonResponsiveLayout(
            title: 'Pokedex',
            child: PokemonsListView(),
          ),
          routes: [
            GoRoute(
              path: 'pokemon/:id',
              builder: (context, state) {
                final id = state.pathParameters['id']!;
                final extra = state.extra as String?;

                return BlocProvider(
                  create: (context) {
                    final cubit = PokemonDetailCubit(pokemonId: id);
                    unawaited(cubit.fetchPokemonDetail());
                    return cubit;
                  },
                  child: PokemonResponsiveLayout(
                    title: 'Pokemon Detail',
                    secondaryChild: PokemonDetailedView(
                      pokemonId: id,
                      initialImageUrl: extra ?? '',
                    ),
                    child: const PokemonsListView(),
                  ),
                );
              },
            ),
          ],
        ),
      ],
    ),
  ],
);
