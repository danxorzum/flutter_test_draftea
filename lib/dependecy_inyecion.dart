import 'package:data/data.dart';
import 'package:dio/dio.dart';
import 'package:domain/domain.dart';
import 'package:get_it/get_it.dart';
import 'package:pokemon_test/app/cubits/cubits.dart';
import 'package:pokemon_test/interceptors/connectivity_interceptor.dart';
import 'package:pokemon_test/router/app_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> dependencyInjection() async {
  final getIt = GetIt.instance;

  getIt
    // External dependencies
    ..registerLazySingleton(ConnectionCubit.new)
    ..registerSingleton(appRouter)
    ..registerLazySingleton(() {
      final dio = Dio();
      dio.interceptors.add(
        ConnectivityInterceptor(getIt.get<ConnectionCubit>()),
      );
      return dio;
    })
    ..registerLazySingletonAsync(() async {
      final prefsWithCache = await SharedPreferencesWithCache.create(
        cacheOptions: const SharedPreferencesWithCacheOptions(),
      );
      return prefsWithCache;
    })
    // Data Sources
    ..registerLazySingleton(
      () => DioPokemonDataSource(dio: getIt.get<Dio>()),
    )
    ..registerLazySingleton(
      () => SharedPreferencePokemonDataSource(
        sharedPreferences: getIt.get<SharedPreferencesWithCache>(),
      ),
    )
    // Repositories
    ..registerLazySingleton(
      () => DioPokemonsRepository(
        getIt.get<DioPokemonDataSource>(),
      ),
    )
    ..registerLazySingleton(
      () => CachePokemonsProxyRepository(
        repository: getIt.get<DioPokemonsRepository>(),
        cacheDataSource: getIt.get<SharedPreferencePokemonDataSource>(),
      ),
    )
    // Abstract Repository Interface (use this in BLoCs/Cubits)
    ..registerLazySingleton<PokemonsRepository>(
      () => getIt.get<CachePokemonsProxyRepository>(),
    );
}
