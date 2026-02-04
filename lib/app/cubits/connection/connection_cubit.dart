import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'connection_state.dart';

class ConnectionCubit extends Cubit<NetworkConnectionState> {
  ConnectionCubit() : super(ConnectionInitial());

  void updateConnection({required bool hasConnection}) {
    if (hasConnection) {
      emit(WithConnection());
    } else {
      emit(WithoutConnection());
    }
  }
}
