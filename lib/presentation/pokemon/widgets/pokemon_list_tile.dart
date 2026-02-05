import 'package:domain/domain.dart';
import 'package:pokemon_test/presentation/pokemon/widgets/pokemon_image.dart';
import 'package:pokemon_test/widgets/widgets.dart';

class PokemonListTile extends StatelessWidget {
  const PokemonListTile({
    required this.pokemon,
    required this.isSelected,
    required this.onTap,
    required this.hasHero,
    super.key,
  });

  final Pokemon pokemon;
  final bool isSelected;
  final VoidCallback onTap;
  final bool hasHero;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    return Card(
      elevation: isSelected ? 2 : 0,
      color: isSelected ? context.colorScheme.secondaryContainer : null,
      child: ListTile(
        leading: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: colorScheme.primaryContainer.withValues(alpha: 0.4),
          ),
          child: PokemonImage(
            imageUrl: pokemon.imageUrl,
            heroTag: hasHero ? 'pokemon:hero:${pokemon.id}' : null,
          ),
        ),
        title: Text(
          'N.º${pokemon.id}',
          style: context.textTheme.titleSmall?.copyWith(
            color: context.colorScheme.primary.withValues(alpha: 0.8),
          ),
        ),
        subtitle: Text(
          pokemon.name,
          style: context.textTheme.titleLarge?.copyWith(
            color: context.colorScheme.primary,
          ),
        ),
        selected: isSelected,
        onTap: onTap,
        trailing: Icon(
          isSelected ? Icons.check : Icons.arrow_forward_ios,
          color: context.colorScheme.primary,
        ),
      ),
    );
  }
}
