import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:pokemon_test/theme/theme.dart';

class PokemonTypeChip extends StatelessWidget {
  const PokemonTypeChip({required this.type, super.key});

  final PokemonType type;

  @override
  Widget build(BuildContext context) {
    final typeColor = getColorByType(type);
    return Chip(
      backgroundColor: typeColor,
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
