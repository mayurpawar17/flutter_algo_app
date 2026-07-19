import 'package:blogApp/core/error/exception.dart';
import 'package:blogApp/core/error/failure.dart';
import 'package:blogApp/features/authentication/data/remoteDataSource/auth_remote_data_source.dart';
import 'package:blogApp/features/authentication/domain/repository/auth_repository.dart';
import 'package:fpdart/src/either.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource authRemoteDataSource;

  const AuthRepositoryImpl({required this.authRemoteDataSource});

  @override
  Future<Either<Failure, String>> loginWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final user = await authRemoteDataSource.loginWithEmailAndPassword(
        email: email,
        password: password,
      );

      return right(user);
    } on ServerException catch (e) {
      print("AuthRepositoryImpl Login Failure: ${e.message}");
      return left(Failure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, String>> registerWithEmailAndPassword({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final user = await authRemoteDataSource.registerWithEmailAndPassword(
        name: name,
        email: email,
        password: password,
      );

      return right(user);
    } on ServerException catch (e) {
      print("AuthRepositoryImpl Register Failure: ${e.message}");
      return left(Failure(message: e.message));
    }
  }
}
