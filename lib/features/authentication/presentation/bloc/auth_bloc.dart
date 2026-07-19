import 'package:blogApp/features/authentication/domain/usecases/login_use_case.dart';
import 'package:blogApp/features/authentication/domain/usecases/register_use_case.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final RegisterUseCase registerUseCase;
  final LoginUseCase loginUseCase;

  AuthBloc({required this.registerUseCase, required this.loginUseCase})
    : super(AuthInitial()) {
    on<RegisterEvent>((event, emit) async {
      print("AuthBloc: RegisterEvent received for ${event.email}");
      emit(AuthLoading());

      final response = await registerUseCase(
        RegisterRequest(event.name, event.email, event.password),
      );

      response.fold(
        (l) {
          print("AuthBloc: Registration Failure - ${l.message}");
          emit(AuthFailure(message: l.message));
        },
        (r) {
          print("AuthBloc: Registration Success - UserId: $r");
          emit(AuthSuccess(userId: r.toString()));
        },
      );
    });

    on<LoginEvent>((event, emit) async {
      print("AuthBloc: LoginEvent received for ${event.email}");
      emit(AuthLoading());

      final response = await loginUseCase(
        LoginRequest(event.email, event.password),
      );

      response.fold(
        (l) {
          print("AuthBloc: Login Failure - ${l.message}");
          emit(AuthFailure(message: l.message));
        },
        (r) {
          print("AuthBloc: Login Success - UserId: $r");
          emit(AuthSuccess(userId: r.toString()));
        },
      );
    });
  }
}
