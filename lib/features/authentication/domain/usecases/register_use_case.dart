import 'package:blogApp/core/error/failure.dart';
import 'package:blogApp/core/usecase/use_case.dart';
import 'package:blogApp/features/authentication/domain/repository/auth_repository.dart';
import 'package:fpdart/src/either.dart';

class RegisterUseCase implements UseCase<String, RegisterRequest> {
  final AuthRepository authRepository;

  const RegisterUseCase({required this.authRepository});

  @override
  Future<Either<Failure, String>> call(RegisterRequest registerRequest) async {
    return await authRepository.registerWithEmailAndPassword(
      name: registerRequest.name,
      email: registerRequest.email,
      password: registerRequest.password,
    );
  }
}

class RegisterRequest {
  final String name;
  final String email;
  final String password;

  RegisterRequest(this.name, this.email, this.password);
}
