import 'package:pokemon_test/widgets/widgets.dart';

class PokemonStatsCard extends StatelessWidget {
  const PokemonStatsCard({
    required this.height,
    required this.weight,
    super.key,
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
