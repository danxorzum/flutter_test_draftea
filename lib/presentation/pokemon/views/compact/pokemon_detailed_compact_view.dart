import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokemon_test/presentation/pokemon/cubits/cubits.dart';
import 'package:pokemon_test/presentation/pokemon/widgets/widgets.dart';
import 'package:pokemon_test/widgets/widgets.dart';

class PokemonDetailedCompactView extends StatelessWidget {
  const PokemonDetailedCompactView({
    required this.pokemonId,
    required this.initialImageUrl,
    super.key,
  });

  final String pokemonId;
  final String initialImageUrl;

  @override
  Widget build(BuildContext context) {
    final detailCubit = context.watch<PokemonDetailCubit>();
    final state = detailCubit.state;

    return switch (state) {
      PokemonDetailLoadingState() => _DefaultView(
        pokemonId: pokemonId,
        imageUrl: initialImageUrl,
      ),
      PokemonDetailSuccessState(:final pokemon) => SingleChildScrollView(
        child: DetailedPokemonWidget(
          pokemon: pokemon,
        ),
      ),
      PokemonDetailErrorState(:final error) => _Error(
        error: error,
        pokemonId: pokemonId,
        imageUrl: initialImageUrl,
      ),
    };
  }
}

class _DefaultView extends StatelessWidget {
  const _DefaultView({
    required this.pokemonId,
    required this.imageUrl,
  });

  final String pokemonId;
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: Column(
          children: [
            PokemonImage(
              imageUrl: imageUrl,
              heroTag: 'pokemon:hero:$pokemonId',
            ),
          ],
        ),
      ),
    );
  }
}

class _Error extends StatelessWidget {
  const _Error({
    required this.error,
    required this.pokemonId,
    required this.imageUrl,
  });

  final PokemonDetailError error;
  final String pokemonId;
  final String imageUrl;

  String _errorMessage(BuildContext context) {
    return switch (error) {
      PokemonDetailError.notFound => context.words.pokemonDetailErrorNotFound,
      PokemonDetailError.cannotFetch =>
        context.words.pokemonDetailErrorCannotFetchPokemonDetail,
    };
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _DefaultView(pokemonId: pokemonId, imageUrl: imageUrl),
        ErrorRetrier(
          message: _errorMessage(context),
          pokemonId: pokemonId,
          imageUrl: imageUrl,
          onRetry: () =>
              context.read<PokemonDetailCubit>().fetchPokemonDetail(),
        ),
      ],
    );
  }
}
