import 'package:blogApp/core/error/failure.dart';
import 'package:blogApp/core/usecase/use_case.dart';
import 'package:blogApp/features/authentication/domain/repository/auth_repository.dart';
import 'package:fpdart/fpdart.dart';

class LoginUseCase implements UseCase<String, LoginRequest> {
  final AuthRepository authRepository;

  const LoginUseCase({required this.authRepository});

  @override
  Future<Either<Failure, String>> call(LoginRequest loginRequest) async {
    return await authRepository.loginWithEmailAndPassword(
      email: loginRequest.email,
      password: loginRequest.password,
    );
  }
}

class LoginRequest {
  final String email;
  final String password;

  LoginRequest(this.email, this.password);
}
