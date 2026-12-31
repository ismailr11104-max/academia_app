import 'package:academia_app/core/services/network/auth_client.dart';
import 'package:academia_app/core/services/network/auth_client_impl.dart';
import 'package:academia_app/core/services/network/firestore_database_client.dart';
import 'package:academia_app/core/services/network/firestore_database_client_impl.dart';
import 'package:academia_app/feature/auth/data/data_sources/email_auth_datasource.dart';
import 'package:academia_app/feature/auth/data/data_sources/email_auth_datasource_impl.dart';
import 'package:academia_app/feature/auth/data/data_sources/social_auth_datasource.dart';
import 'package:academia_app/feature/auth/data/data_sources/social_auth_datasource_impl.dart';
import 'package:academia_app/feature/auth/data/repositories/email_auth_repository_impl.dart';
import 'package:academia_app/feature/auth/data/repositories/social_auth_repository_impl.dart';
import 'package:academia_app/feature/auth/domain/repositories/email_auth_repository.dart';
import 'package:academia_app/feature/auth/domain/repositories/social_auth_repository.dart';
import 'package:academia_app/feature/auth/domain/use_cases/sign_in_usecase.dart';
import 'package:academia_app/feature/auth/domain/use_cases/sign_in_with_facebook_usecase.dart';
import 'package:academia_app/feature/auth/domain/use_cases/sign_in_with_google_usecase.dart';
import 'package:academia_app/feature/auth/domain/use_cases/sign_up_usecase.dart';
import 'package:academia_app/feature/auth/presentation/bloc/sign_in/sign_in_bloc.dart';
import 'package:academia_app/feature/auth/presentation/bloc/sign_up/sign_up_bloc.dart';
import 'package:academia_app/feature/auth/presentation/bloc/social_auth/social_auth_bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  // Firebase
  sl.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);

  sl.registerLazySingleton<FirebaseFirestore>(() => FirebaseFirestore.instance);

  sl.registerLazySingleton<FirestoreDatabaseClient>(
    () => FirestoreDatabaseClientImpl(sl()),
  );

  sl.registerLazySingleton<AuthClient>(() => AuthClientImpl(sl(), sl()));
  // Email Authentication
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

  // Social Authentication
  sl.registerLazySingleton<SocialAuthDataSource>(
    () => SocialAuthDataSourceImpl(sl()),
  );

  sl.registerLazySingleton<SocialAuthRepository>(
    () => SocialAuthRepositoryImpl(sl()),
  );

  sl.registerLazySingleton<SignInWithGoogleUseCase>(
    () => SignInWithGoogleUseCase(sl()),
  );

  sl.registerLazySingleton<SignInWithFacebookUseCase>(
    () => SignInWithFacebookUseCase(sl()),
  );

  sl.registerFactory<SocialAuthBloc>(
    () => SocialAuthBloc(googleUseCase: sl(), facebookUseCase: sl()),
  );
}
