import 'package:flutter/material.dart';
import 'package:pokemon_test/l10n/l10n.dart';
import 'package:pokemon_test/widgets/extensions/context_x.dart';

final class ErrorRetrier extends StatelessWidget {
  const ErrorRetrier({
    required this.message,
    required this.pokemonId,
    required this.imageUrl,
    required this.onRetry,
    super.key,
  });

  final String message;
  final String pokemonId;
  final String imageUrl;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final words = context.words;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 64,
            color: colorScheme.error,
          ),
          const SizedBox(height: 16),
          Text(
            message,
            style: context.textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh),
            label: Text(words.pokemonDetailRetryButtonLabel),
          ),
        ],
      ),
    );
  }
}
