import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginInitialState()) {
    on<LoginEvent>((event, emit) async {
      try {
        emit(LoginLoadingState());
        AuthResponse authResponse = await Supabase.instance.client.auth
            .signInWithPassword(email: event.email, password: event.password);
        if (authResponse.user!.appMetadata['role'] == 'admin') {
          emit(LoginSuccessState());
        } else {
          emit(LoginFailureState());
        }
      } catch (e) {
        emit(LoginFailureState());
      }
    });
  }
}
