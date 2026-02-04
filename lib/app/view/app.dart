import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:pokemon_test/app/cubits/cubits.dart';
import 'package:pokemon_test/l10n/l10n.dart';

final _scaffoldMessengerKey = GlobalKey<ScaffoldMessengerState>();

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: GetIt.I<ConnectionCubit>(),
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

    Future<void> checkConnectivity() async {
      try {
        final result = await Connectivity().checkConnectivity();
        if (!mounted) return;
        _updateConnection(result, connectionCubit);
      } catch (e) {
        debugPrint('Error checking connectivity: $e');
      }
    }

    checkConnectivity();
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
    return BlocListener<ConnectionCubit, NetworkConnectionState>(
      listener: (context, state) {
        if (state is WithConnection) {
          print('With connection');
          _scaffoldMessengerKey.currentState?.clearMaterialBanners();
        } else if (state is WithoutConnection) {
          print('Without connection');
          _scaffoldMessengerKey.currentState?.showMaterialBanner(
            MaterialBanner(
              content: const Text('No connection'),
              actions: [
                TextButton(onPressed: () {}, child: const Text('Retry')),
              ],
            ),
          );
        }
      },
      child: MaterialApp.router(
        theme: ThemeData(
          appBarTheme: AppBarTheme(
            backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          ),
          useMaterial3: true,
        ),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: GetIt.I<GoRouter>(),

        scaffoldMessengerKey: _scaffoldMessengerKey,
      ),
    );
  }
}
