import 'package:blogApp/core/error/exception.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract interface class AuthRemoteDataSource {
  Future<String> registerWithEmailAndPassword({
    required String name,
    required String email,
    required String password,
  });

  Future<String> loginWithEmailAndPassword({
    required String email,
    required String password,
  });
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final SupabaseClient supabaseClient;

  const AuthRemoteDataSourceImpl({required this.supabaseClient});

  @override
  Future<String> loginWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      print("Logging in with email: $email");
      final response = await supabaseClient.auth.signInWithPassword(
        password: password,
        email: email,
      );

      if (response.user == null) {
        print("Login failed: user is null");
        throw const ServerException(message: "user is null");
      }

      print("Login successful for user: ${response.user!.id}");
      return response.user!.id;
    } on AuthException catch (e) {
      print("Login AuthException: ${e.message}");
      throw ServerException(message: e.message);
    } catch (e) {
      print("Login Unknown Exception: $e");
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<String> registerWithEmailAndPassword({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      print("Registering user with email: $email");
      final response = await supabaseClient.auth.signUp(
        password: password,
        email: email,
        data: {'name': name},
      );
      if (response.user == null) {
        print("Registration failed: user is null");
        throw const ServerException(message: "user is null");
      }

      print("Registration successful for user: ${response.user!.id}");
      return response.user!.id;
    } on AuthException catch (e) {
      print("Registration AuthException: ${e.message}");
      throw ServerException(message: e.message);
    } catch (e) {
      print("Registration Unknown Exception: $e");
      throw ServerException(message: e.toString());
    }
  }
}
