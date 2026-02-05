import 'package:pokemon_test/widgets/widgets.dart';

class PokemonImage extends StatelessWidget {
  const PokemonImage({
    required this.imageUrl,
    this.heroTag,
    super.key,
  });

  final String imageUrl;

  /// Optional Hero tag. If null, no Hero animation is applied.
  final String? heroTag;

  @override
  Widget build(BuildContext context) {
    final image = ConstrainedBox(
      constraints: const BoxConstraints(
        maxWidth: 300,
        maxHeight: 300,
        minHeight: 24,
        minWidth: 24,
      ),
      child: AspectRatio(
        aspectRatio: 1,
        child: SizedBox.square(
          dimension: 200,
          child: CachedNetworkImage(
            cacheKey: imageUrl,
            imageUrl: imageUrl,
            width: 200,
            height: 200,
            fit: BoxFit.contain,
            placeholder: (_, _) => const Center(
              child: SizedBox.square(
                dimension: 24,
                child: CircularProgressIndicator(),
              ),
            ),
            errorWidget: (context, _, _) => Icon(
              Icons.error_outline,
              color: context.colorScheme.error,
            ),
            fadeInDuration: Duration.zero,
            fadeOutDuration: Duration.zero,
          ),
        ),
      ),
    );

    if (heroTag == null) {
      return image;
    }

    return Hero(
      tag: heroTag!,
      child: image,
    );
  }
}
