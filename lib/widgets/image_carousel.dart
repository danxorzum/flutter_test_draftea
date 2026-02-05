import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:pokemon_test/widgets/extensions/context_x.dart';

class PokemonImageCarousel extends StatefulWidget {
  const PokemonImageCarousel({
    required this.imagesUrls,
    required this.imageHeight,
    required this.imageWidth,
    super.key,
  });

  final List<String> imagesUrls;
  final double? imageHeight;
  final double? imageWidth;

  @override
  State<PokemonImageCarousel> createState() => _PokemonImageCarouselState();
}

class _PokemonImageCarouselState extends State<PokemonImageCarousel> {
  static const _animationDuration = Duration(milliseconds: 300);
  static const _indicatorAnimationDuration = Duration(milliseconds: 200);

  late final PageController _pageController;
  int _currentPage = 0;

  List<String> get _images => widget.imagesUrls;
  int get _imageCount => _images.length;
  bool get _hasMultipleImages => _imageCount > 1;
  bool get _showNavigationButtons => kIsWeb && _hasMultipleImages;
  bool get _canGoBack => _currentPage > 0;
  bool get _canGoForward => _currentPage < _imageCount - 1;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int page) => setState(() => _currentPage = page);

  void _animateToPage(int page) => unawaited(
    _pageController.animateToPage(
      page,
      duration: _animationDuration,
      curve: Curves.easeInOut,
    ),
  );

  void _goToPrevious() => _canGoBack ? _animateToPage(_currentPage - 1) : null;

  void _goToNext() => _canGoForward ? _animateToPage(_currentPage + 1) : null;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: widget.imageHeight,
    width: double.infinity,
    child: Stack(
      children: [
        _buildPageView(),
        if (_hasMultipleImages)
          Positioned(
            left: 0,
            right: 0,
            bottom: 8,
            child: _PageIndicators(
              count: _imageCount,
              currentIndex: _currentPage,
              animationDuration: _indicatorAnimationDuration,
              onTap: _animateToPage,
            ),
          ),
      ],
    ),
  );

  Widget _buildPageView() {
    final pageView = PageView.builder(
      controller: _pageController,
      onPageChanged: _onPageChanged,
      itemCount: _imageCount,
      itemBuilder: (_, index) => _buildImage(_images[index]),
    );

    if (!_showNavigationButtons) return pageView;

    return Stack(
      children: [
        pageView,
        Positioned.fill(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _NavigationButton(
                icon: Icons.chevron_left,
                onPressed: _canGoBack ? _goToPrevious : null,
              ),
              _NavigationButton(
                icon: Icons.chevron_right,
                onPressed: _canGoForward ? _goToNext : null,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildImage(String imageUrl) => CachedNetworkImage(
    cacheKey: imageUrl,
    imageUrl: imageUrl,
    placeholder: (_, _) => const Center(child: CircularProgressIndicator()),
    errorWidget: (_, _, _) => const Icon(Icons.error),
    fit: BoxFit.contain,
  );
}

class _NavigationButton extends StatelessWidget {
  const _NavigationButton({
    required this.icon,
    required this.onPressed,
  });

  final IconData icon;
  final VoidCallback? onPressed;

  bool get _isEnabled => onPressed != null;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final iconColor = _isEnabled
        ? colorScheme.secondaryContainer
        : colorScheme.secondaryContainer.withValues(alpha: 0.3);

    return IconButton(
      onPressed: onPressed,
      icon: Icon(icon, size: 32, color: iconColor),
      style: IconButton.styleFrom(
        backgroundColor: colorScheme.surface.withValues(alpha: 0.7),
      ),
    );
  }
}

class _PageIndicators extends StatelessWidget {
  const _PageIndicators({
    required this.count,
    required this.currentIndex,
    required this.animationDuration,
    required this.onTap,
  });

  final int count;
  final int currentIndex;
  final Duration animationDuration;
  final void Function(int) onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (index) {
        final isActive = index == currentIndex;
        return GestureDetector(
          onTap: () => onTap(index),
          child: AnimatedContainer(
            duration: animationDuration,
            margin: const EdgeInsets.symmetric(horizontal: 4),
            width: isActive ? 24 : 8,
            height: 8,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              color: isActive
                  ? colorScheme.primary
                  : colorScheme.primary.withValues(alpha: 0.3),
            ),
          ),
        );
      }),
    );
  }
}
