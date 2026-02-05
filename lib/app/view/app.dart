import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:pokemon_test/app/cubits/cubits.dart';
import 'package:pokemon_test/l10n/l10n.dart';
import 'package:pokemon_test/presentation/pokemon/cubits/pokemon_list/pokemon_list_cubit.dart';
import 'package:pokemon_test/theme/app_theme.dart';

final _scaffoldMessengerKey = GlobalKey<ScaffoldMessengerState>();

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: GetIt.I<ConnectionCubit>()),
        BlocProvider.value(value: GetIt.I<PokemonListCubit>()),
        BlocProvider(
          create: (context) => ThemeCubit(),
        ),
      ],
      child: const _MaterialApp(),
    );
  }
}

class _MaterialApp extends StatefulWidget {
  const _MaterialApp();

  @override
  State<_MaterialApp> createState() => _MaterialAppState();
}

class _MaterialAppState extends State<_MaterialApp> {
  late final StreamSubscription<List<ConnectivityResult>> subscription;

  @override
  void initState() {
    super.initState();
    final connectionCubit = context.read<ConnectionCubit>();
    subscription = Connectivity().onConnectivityChanged.listen((result) {
      _updateConnection(result, connectionCubit);
    });
  }

  void _updateConnection(
    List<ConnectivityResult> result,
    ConnectionCubit connectionCubit,
  ) {
    final hasConnection =
        result.contains(ConnectivityResult.mobile) ||
        result.contains(ConnectivityResult.wifi) ||
        result.contains(ConnectivityResult.ethernet) ||
        result.contains(ConnectivityResult.vpn);

    connectionCubit.updateConnection(
      hasConnection: hasConnection,
    );
  }

  @override
  void dispose() {
    unawaited(subscription.cancel());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeCubit = context.watch<ThemeCubit>();
    final themeMode = switch (themeCubit.state) {
      ThemeLight() => ThemeMode.light,
      ThemeDark() => ThemeMode.dark,
    };
    return BlocListener<ConnectionCubit, NetworkConnectionState>(
      listener: _connectionListener,
      child: MaterialApp.router(
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: themeMode,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: GetIt.I<GoRouter>(),
        scaffoldMessengerKey: _scaffoldMessengerKey,
      ),
    );
  }

  void _connectionListener(BuildContext context, NetworkConnectionState state) {
    if (state is WithConnection) {
      _scaffoldMessengerKey.currentState?.clearMaterialBanners();
    } else if (state is WithoutConnection) {
      _scaffoldMessengerKey.currentState?.showMaterialBanner(
        MaterialBanner(
          content: const Text('No connection'),
          actions: [
            TextButton(onPressed: () {}, child: const Text('Retry')),
          ],
        ),
      );
    }
  }
}
