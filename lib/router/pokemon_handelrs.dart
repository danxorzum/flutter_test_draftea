part of 'app_router.dart';

Page<dynamic> pokemonListPageBuilder(
  BuildContext context,
  GoRouterState state,
) {
  GetIt.I<PokemonListCubit>().clearSelection();

  final view = PokemonResponsiveLayout(
    title: context.words.pokemonTestApp,

    compactChild: const PokemonsCompactView(),
    expandedChild: const PokemonsExpandedView(
      key: ValueKey('pokemon_list'),
    ),
    // PokemonsListView(
    //   key: ValueKey('pokemon_list'),
    // ),
  );
  final width = MediaQuery.of(context).size.width;
  if (width > 600) {
    return NoTransitionPage(child: view);
  }
  return MaterialPage(child: view);
}

Page<dynamic> pokemonDetailPageBuilder(
  BuildContext context,
  GoRouterState state,
) {
  final id = state.pathParameters['id']!;
  final extra = state.extra as String?;

  // Ensure the pokemon is selected (for split-view Hero logic)
  GetIt.I<PokemonListCubit>().selectPokemon(id);

  final view = MultiBlocProvider(
    providers: [
      BlocProvider(
        key: ValueKey(id),
        create: (context) {
          final cubit = PokemonDetailCubit(pokemonId: id);
          unawaited(cubit.fetchPokemonDetail());
          return cubit;
        },
      ),
    ],
    child: PokemonResponsiveLayout(
      title: 'Pokemon Detail',

      // Hero is enabled but will be hidden for the selected pokemon
      compactChild: PokemonDetailedCompactView(
        pokemonId: id,
        initialImageUrl: extra ?? '',
      ),
      expandedChild: PokemonDetailedExpandedView(
        pokemonId: id,
        initialImageUrl: extra ?? '',
        key: const ValueKey('pokemon_detailed'),
      ),
    ),
  );

  final width = MediaQuery.of(context).size.width;
  if (width > 600) {
    return NoTransitionPage(child: view);
  }
  return MaterialPage(child: view);
}
