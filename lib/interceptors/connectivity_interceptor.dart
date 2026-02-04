import 'package:dio/dio.dart';
import 'package:pokemon_test/app/cubits/cubits.dart';

class ConnectivityInterceptor extends Interceptor {
  const ConnectivityInterceptor(this.connectionCubit);

  final ConnectionCubit connectionCubit;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final state = connectionCubit.state;
    if (state is WithoutConnection) {
      return handler.reject(
        DioException(
          requestOptions: options,
          error: 'No internet connection',
          type: DioExceptionType.connectionError,
        ),
      );
    }

    return super.onRequest(options, handler);
  }
}
