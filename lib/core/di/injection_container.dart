import 'package:academia_app/core/services/network/auth_client.dart';
import 'package:academia_app/core/services/network/auth_client_impl.dart';
import 'package:academia_app/feature/auth/data/data_sources/email_auth_datasource.dart';
import 'package:academia_app/feature/auth/data/data_sources/email_auth_datasource_impl.dart';
import 'package:academia_app/feature/auth/data/repositories/email_auth_repository_impl.dart';
import 'package:academia_app/feature/auth/domain/repositories/email_auth_repository.dart';
import 'package:academia_app/feature/auth/domain/use_cases/sign_in_usecase.dart';
import 'package:academia_app/feature/auth/domain/use_cases/sign_up_usecase.dart';
import 'package:academia_app/feature/auth/presentation/bloc/sign_up/sign_up_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';

import '../../feature/auth/presentation/bloc/sign_in/sign_in_bloc.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  sl.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);

  sl.registerLazySingleton<AuthClient>(() => AuthClientImpl(sl()));

  sl.registerLazySingleton<EmailAuthDataSource>(
    () => EmailAuthDataSourceImpl(sl()),
  );

  sl.registerLazySingleton<EmailAuthRepository>(
    () => EmailAuthRepositoryImpl(sl()),
  );

  sl.registerLazySingleton<SignInUseCase>(() => SignInUseCase(sl()));

  sl.registerFactory<SignInBloc>(() => SignInBloc(sl()));

  sl.registerLazySingleton<SignUpUseCase>(() => SignUpUseCase(sl()));

  sl.registerFactory<SignUpBloc>(() => SignUpBloc(sl()));
}
