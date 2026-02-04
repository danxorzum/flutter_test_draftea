import 'package:cached_network_image/cached_network_image.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokemon_test/presentation/pokemon/cubits/cubits.dart';

/// {@template pokemon_detailed_view}
/// View that displays the detailed information of a Pokemon.
/// {@endtemplate}
class PokemonDetailedView extends StatelessWidget {
  /// {@macro pokemon_detailed_view}
  const PokemonDetailedView({
    required this.pokemonId,
    required this.initialImageUrl,
    super.key,
  });

  /// The ID of the Pokemon to display.
  final String pokemonId;

  /// The initial image URL to display for the Hero animation.
  final String initialImageUrl;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PokemonDetailCubit, PokemonDetailState>(
      builder: (context, state) {
        return switch (state.status) {
          PokemonDetailStatus.initial ||
          PokemonDetailStatus.loading => _LoadingView(
            pokemonId: pokemonId,
            imageUrl: initialImageUrl,
          ),
          PokemonDetailStatus.error => _ErrorView(error: state.error),
          PokemonDetailStatus.success => _SuccessView(
            pokemon: state.pokemon!,
            initialImageUrl: initialImageUrl,
          ),
        };
      },
    );
  }
}

class _LoadingView extends StatelessWidget {
  const _LoadingView({
    required this.pokemonId,
    required this.imageUrl,
  });

  final String pokemonId;
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Center(
            child: Hero(
              tag: pokemonId,
              child: SizedBox(
                height: 200,
                child: CachedNetworkImage(
                  imageUrl: imageUrl,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
          const SizedBox(height: 48),
          const CircularProgressIndicator(),
        ],
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({this.error});

  final PokemonDetailError? error;

  @override
  Widget build(BuildContext context) {
    final message = switch (error) {
      PokemonDetailError.notFound => 'Pokemon not found',
      PokemonDetailError.cannotFetch => 'Cannot fetch Pokemon details',
      null => 'An unknown error occurred',
    };

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 64,
            color: Theme.of(context).colorScheme.error,
          ),
          const SizedBox(height: 16),
          Text(
            message,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () =>
                context.read<PokemonDetailCubit>().fetchPokemonDetail(),
            icon: const Icon(Icons.refresh),
            label: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}

class _SuccessView extends StatelessWidget {
  const _SuccessView({
    required this.pokemon,
    required this.initialImageUrl,
  });

  final PokemonDetailed pokemon;
  final String initialImageUrl;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Pokemon Image with Hero animation
          Center(
            child: Hero(
              tag: pokemon.id,
              child: _PokemonImageCarousel(
                imagesUrls: pokemon.imagesUrls,
                initialImageUrl: initialImageUrl,
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Pokemon Name
          Text(
            pokemon.name.toUpperCase(),
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),

          // Pokemon ID
          Text(
            '#${pokemon.id}',
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),

          // Pokemon Types
          _TypesSection(types: pokemon.types),
          const SizedBox(height: 24),

          // Pokemon Stats
          _StatsCard(
            height: pokemon.height,
            weight: pokemon.weight,
          ),
        ],
      ),
    );
  }
}

class _PokemonImageCarousel extends StatelessWidget {
  const _PokemonImageCarousel({
    required this.imagesUrls,
    required this.initialImageUrl,
  });

  final List<String> imagesUrls;
  final String initialImageUrl;

  @override
  Widget build(BuildContext context) {
    // Ensure we have images to show
    final images = imagesUrls.isEmpty ? [initialImageUrl] : imagesUrls;

    return SizedBox(
      height: 200,
      child: PageView.builder(
        itemCount: images.length,
        itemBuilder: (context, index) {
          return CachedNetworkImage(
            imageUrl: images[index],
            placeholder: (context, url) => const Center(
              child: CircularProgressIndicator(),
            ),
            errorWidget: (context, url, error) => const Icon(Icons.error),
            fit: BoxFit.contain,
          );
        },
      ),
    );
  }
}

class _TypesSection extends StatelessWidget {
  const _TypesSection({required this.types});

  final List<PokemonType> types;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 8,
      runSpacing: 8,
      children: types.map((type) => _TypeChip(type: type)).toList(),
    );
  }
}

class _TypeChip extends StatelessWidget {
  const _TypeChip({required this.type});

  final PokemonType type;

  Color get _typeColor => switch (type) {
    PokemonType.normal => const Color(0xFFA8A878),
    PokemonType.fighting => const Color(0xFFC03028),
    PokemonType.flying => const Color(0xFFA890F0),
    PokemonType.poison => const Color(0xFFA040A0),
    PokemonType.ground => const Color(0xFFE0C068),
    PokemonType.rock => const Color(0xFFB8A038),
    PokemonType.bug => const Color(0xFFA8B820),
    PokemonType.ghost => const Color(0xFF705898),
    PokemonType.steel => const Color(0xFFB8B8D0),
    PokemonType.fire => const Color(0xFFF08030),
    PokemonType.water => const Color(0xFF6890F0),
    PokemonType.grass => const Color(0xFF78C850),
    PokemonType.electric => const Color(0xFFF8D030),
    PokemonType.psychic => const Color(0xFFF85888),
    PokemonType.ice => const Color(0xFF98D8D8),
    PokemonType.dragon => const Color(0xFF7038F8),
    PokemonType.dark => const Color(0xFF705848),
    PokemonType.fairy => const Color(0xFFEE99AC),
    PokemonType.stellar => const Color(0xFF7CC7B2),
    PokemonType.unknown => const Color(0xFF68A090),
  };

  @override
  Widget build(BuildContext context) {
    return Chip(
      backgroundColor: _typeColor,
      label: Text(
        type.name.toUpperCase(),
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _StatsCard extends StatelessWidget {
  const _StatsCard({
    required this.height,
    required this.weight,
  });

  final int height;
  final int weight;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _StatItem(
              icon: Icons.straighten,
              label: 'Height',
              value: '${height / 10} m',
            ),
            Container(
              width: 1,
              height: 48,
              color: theme.dividerColor,
            ),
            _StatItem(
              icon: Icons.fitness_center,
              label: 'Weight',
              value: '${weight / 10} kg',
            ),
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  const _StatItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: theme.colorScheme.primary),
        const SizedBox(height: 4),
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
