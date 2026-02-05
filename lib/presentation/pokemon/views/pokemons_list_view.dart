// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:go_router/go_router.dart';
// import 'package:pokemon_test/presentation/pokemon/cubits/cubits.dart';
// import 'package:pokemon_test/presentation/pokemon/widgets/pokemon_list_tile.dart';
// import 'package:pokemon_test/presentation/pokemon/widgets/widgets.dart';
// import 'package:very_good_infinite_list/very_good_infinite_list.dart';

// class PokemonsListView extends StatefulWidget {
//   const PokemonsListView({
//     super.key,
//   });

//   @override
//   State<PokemonsListView> createState() => _PokemonsListViewState();
// }

// class _PokemonsListViewState extends State<PokemonsListView> {
//   late final ScrollController _scrollController;
//   bool _isUpdatingFromCubit = false;

//   @override
//   void initState() {
//     super.initState();
//     final cubit = context.read<PokemonListCubit>();

//     // Initialize with saved scroll position
//     _scrollController = ScrollController(
//       initialScrollOffset: cubit.state.scrollOffset,
//     );

//     // Listen to scroll changes and save position
//     _scrollController.addListener(_onScroll);
//   }

//   void _onScroll() {
//     // Don't update cubit if we're syncing from cubit (avoid infinite loop)
//     if (_isUpdatingFromCubit) return;

//     final cubit = context.read<PokemonListCubit>();
//     cubit.updateScrollOffset(_scrollController.offset);
//   }

//   void _syncScrollFromCubit(double offset) {
//     // Only sync if the position is different (changed externally)
//     if ((_scrollController.offset - offset).abs() > 1) {
//       _isUpdatingFromCubit = true;
//       WidgetsBinding.instance.addPostFrameCallback((_) {
//         if (_scrollController.hasClients) {
//           _scrollController.jumpTo(offset);
//         }
//         _isUpdatingFromCubit = false;
//       });
//     }
//   }

//   @override
//   void dispose() {
//     _scrollController
//       ..removeListener(_onScroll)
//       ..dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return BlocListener<PokemonListCubit, PokemonListState>(
//       listenWhen: (previous, current) =>
//           previous.scrollOffset != current.scrollOffset,
//       listener: (context, state) {
//         _syncScrollFromCubit(state.scrollOffset);
//       },
//       child: _buildList(),
//     );
//   }

//   Widget _buildList() {
//     final cubit = context.watch<PokemonListCubit>();
//     final state = cubit.state;

//     return Column(
//       children: [
//         Expanded(
//           child: InfiniteList(
//             scrollController: _scrollController,
//             key: const PageStorageKey('pokemon_list'),
//             onFetchData: cubit.fetchPokemons,
//             itemCount: state.pokemons.length,
//             isLoading: state.isLoading,
//             emptyBuilder: (_) => const Center(
//               child: Text('No pokemons'),
//             ),
//             itemBuilder: (context, index) {
//               final pokemon = state.pokemons[index];
//               final isSelected = state.selectedPokemonId == pokemon.id;

//               return PokemonListTile(
//                 pokemon: pokemon,
//                 hasHero: isSelected,
//                 isSelected: isSelected,
//                 onTap: () {
//                   context.goNamed(
//                     'pokemonDetail',
//                     pathParameters: {'id': pokemon.id},
//                     extra: pokemon.imageUrl,
//                   );
//                 },
//               );

//               // return ListTile(
//               //   key: ValueKey(pokemon.id),
//               //   leading: PokemonImage(
//               //     imageUrl: pokemon.imageUrl,
//               //     heroTag: isSelected
//               //         ? 'pokemon:${pokemon.id}'
//               //         : 'pokemon:hero:${pokemon.id}',
//               //   ),
//               //   title: Text(pokemon.name),
//               //   trailing: Text(pokemon.id),
//               //   onTap: () {
//               //     context.goNamed(
//               //       'pokemonDetail',
//               //       pathParameters: {'id': pokemon.id},
//               //       extra: pokemon.imageUrl,
//               //     );
//               //   },
//               // );
//             },
//           ),
//         ),
//       ],
//     );
//   }
// }
