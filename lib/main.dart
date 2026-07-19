import 'package:blogApp/core/appSecret/app_secret.dart';
import 'package:blogApp/features/authentication/data/remoteDataSource/auth_remote_data_source.dart';
import 'package:blogApp/features/authentication/data/repository/auth_repository_impl.dart';
import 'package:blogApp/features/authentication/domain/usecases/login_use_case.dart';
import 'package:blogApp/features/authentication/domain/usecases/register_use_case.dart';
import 'package:blogApp/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:blogApp/features/authentication/presentation/pages/login_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final supabase = await Supabase.initialize(
    url: AppSecret.SUPABASE_URL,
    publishableKey: AppSecret.SUPABASE_KEY,
  );

  final authRemoteDataSource = AuthRemoteDataSourceImpl(
    supabaseClient: supabase.client,
  );
  final authRepository = AuthRepositoryImpl(
    authRemoteDataSource: authRemoteDataSource,
  );

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => AuthBloc(
            registerUseCase: RegisterUseCase(authRepository: authRepository),
            loginUseCase: LoginUseCase(authRepository: authRepository),
          ),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Blog App',
      debugShowCheckedModeBanner: false,
      home: const LoginPage(),
    );
  }
}
