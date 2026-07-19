import 'package:blogApp/features/authentication/domain/usecases/register_use_case.dart';
import 'package:blogApp/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../core/appSecret/app_secret.dart';
import '../features/authentication/data/remoteDataSource/auth_remote_data_source.dart';
import '../features/authentication/data/repository/auth_repository_impl.dart';
import '../features/authentication/domain/repository/auth_repository.dart';
import '../features/authentication/domain/usecases/login_use_case.dart';

final serviceLocator = GetIt.instance;

Future<void> initDependencies() async {
  final supabase = await Supabase.initialize(
    url: AppSecret.SUPABASE_URL,
    publishableKey: AppSecret.SUPABASE_KEY,
  );
  serviceLocator.registerLazySingleton(() => supabase.client);

  _initAuth();
}

void _initAuth() {
  serviceLocator.registerFactory<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(
      supabaseClient: serviceLocator<SupabaseClient>(),
    ),
  );
  serviceLocator.registerFactory<AuthRepository>(
    () => AuthRepositoryImpl(
      authRemoteDataSource: serviceLocator<AuthRemoteDataSource>(),
    ),
  );

  serviceLocator.registerFactory(
    () => RegisterUseCase(authRepository: serviceLocator<AuthRepository>()),
  );

  serviceLocator.registerFactory(
    () => LoginUseCase(authRepository: serviceLocator<AuthRepository>()),
  );

  serviceLocator.registerLazySingleton(
    () => AuthBloc(
      registerUseCase: serviceLocator<RegisterUseCase>(),
      loginUseCase: serviceLocator<LoginUseCase>(),
    ),
  );
}
