import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

import 'package:pokemon_test/presentation/presentation.dart';
import 'package:pokemon_test/router/app_routes.dart';

import 'package:pokemon_test/widgets/widgets.dart';

part 'pokemon_handelrs.dart';

final appRouter = GoRouter(
  initialLocation: '/pokemon',
  onException: (context, state, router) => router.go('/pokemon'),
  routes: [
    GoRoute(
      path: '/pokemon',
      name: AppRoutes.pokemonListRoute,
      pageBuilder: pokemonListPageBuilder,

      routes: [
        GoRoute(
          path: ':id',
          name: AppRoutes.pokemonDetailRoute,
          pageBuilder: pokemonDetailPageBuilder,
        ),
      ],
    ),
  ],
);
