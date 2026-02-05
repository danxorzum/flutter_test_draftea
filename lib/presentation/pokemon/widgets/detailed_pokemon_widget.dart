import 'package:domain/domain.dart';
import 'package:pokemon_test/presentation/pokemon/widgets/pokemon_stats_card.dart';
import 'package:pokemon_test/presentation/pokemon/widgets/pokemon_type_chip.dart';
import 'package:pokemon_test/widgets/widgets.dart';

class DetailedPokemonWidget extends StatelessWidget {
  const DetailedPokemonWidget({required this.pokemon, super.key});

  final PokemonDetailed pokemon;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    return Column(
      children: [
        Hero(
          tag: 'pokemon:hero:${pokemon.id}',
          child: PokemonImageCarousel(
            imagesUrls: pokemon.imagesUrls,
            imageHeight: 300,
            imageWidth: 300,
          ),
        ),
        Text(
          pokemon.name.toUpperCase(),
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          '#${pokemon.id}',
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: pokemon.types
              .map((type) => PokemonTypeChip(type: type))
              .toList(),
        ),
        PokemonStatsCard(
          height: pokemon.height,
          weight: pokemon.weight,
        ),
      ],
    );
  }
}
