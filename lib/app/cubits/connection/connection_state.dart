part of 'connection_cubit.dart';

@immutable
sealed class NetworkConnectionState {}

final class ConnectionInitial extends NetworkConnectionState {}

final class WithConnection extends NetworkConnectionState {}

final class WithoutConnection extends NetworkConnectionState {}
