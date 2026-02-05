import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokemon_test/app/cubits/cubits.dart';
import 'package:pokemon_test/widgets/extensions/context_x.dart';
import 'package:pokemon_test/widgets/painters/painters.dart';

final class PokemonDesktopAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const PokemonDesktopAppBar({
    required this.title,
    super.key,
  });

  final String title;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final titleStyle = context.textTheme.displaySmall?.copyWith(
      color: context.colorScheme.onPrimary,
    );
    final color = Theme.of(context).appBarTheme.backgroundColor;
    return CustomPaint(
      painter: PokedexHeaderPainter(color: color ?? Colors.transparent),
      child: Row(
        children: [
          InkWell(
            onTap: () => context.read<ThemeCubit>().toggleTheme(),
            child: Row(
              spacing: 10,
              children: [
                const SizedBox(
                  width: 20,
                ),
                CustomPaint(
                  painter: PokeballPainter(),
                  child: const SizedBox.square(
                    dimension: 50,
                  ),
                ),
                Text(
                  title,
                  style: titleStyle,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

final class PokemonMobileAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const PokemonMobileAppBar({
    required this.title,
    super.key,
  });

  final String title;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final titleStyle = context.textTheme.displaySmall?.copyWith(
      color: context.colorScheme.onPrimary,
    );
    final color = Theme.of(context).appBarTheme.backgroundColor;
    return CustomPaint(
      painter: PokedexHeaderPainter(color: color ?? Colors.transparent),
      child: AppBar(
        centerTitle: false,
        title: Text(
          title,
          style: titleStyle,
        ),
        actions: [
          InkWell(
            onTap: () {
              context.read<ThemeCubit>().toggleTheme();
            },
            child: CustomPaint(
              painter: PokeballPainter(),
              child: const SizedBox.square(
                dimension: 50,
              ),
            ),
          ),
          const SizedBox(width: 12),
        ],
      ),
    );
  }
}
