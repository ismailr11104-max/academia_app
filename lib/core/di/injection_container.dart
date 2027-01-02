import 'package:academia_app/core/services/network/auth_client.dart';
import 'package:academia_app/core/services/network/auth_client_impl.dart';
import 'package:academia_app/core/services/network/firestore_database_client.dart';
import 'package:academia_app/core/services/network/firestore_database_client_impl.dart';
import 'package:academia_app/feature/auth/data/data_sources/email_auth_datasource.dart';
import 'package:academia_app/feature/auth/data/data_sources/email_auth_datasource_impl.dart';
import 'package:academia_app/feature/auth/data/data_sources/session_data_source.dart';
import 'package:academia_app/feature/auth/data/data_sources/session_data_source_impl.dart';
import 'package:academia_app/feature/auth/data/data_sources/social_auth_datasource.dart';
import 'package:academia_app/feature/auth/data/data_sources/social_auth_datasource_impl.dart';
import 'package:academia_app/feature/auth/data/repositories/email_auth_repository_impl.dart';
import 'package:academia_app/feature/auth/data/repositories/session_repository_impl.dart';
import 'package:academia_app/feature/auth/data/repositories/social_auth_repository_impl.dart';
import 'package:academia_app/feature/auth/domain/repositories/email_auth_repository.dart';
import 'package:academia_app/feature/auth/domain/repositories/session_repository.dart';
import 'package:academia_app/feature/auth/domain/repositories/social_auth_repository.dart';
import 'package:academia_app/feature/auth/domain/use_cases/auth_state_changes_use_case.dart';
import 'package:academia_app/feature/auth/domain/use_cases/sign_in_usecase.dart';
import 'package:academia_app/feature/auth/domain/use_cases/sign_in_with_facebook_usecase.dart';
import 'package:academia_app/feature/auth/domain/use_cases/sign_in_with_google_usecase.dart';
import 'package:academia_app/feature/auth/domain/use_cases/sign_out_use_case.dart';
import 'package:academia_app/feature/auth/domain/use_cases/sign_up_usecase.dart';
import 'package:academia_app/feature/auth/presentation/bloc/session/session_bloc.dart';
import 'package:academia_app/feature/auth/presentation/bloc/sign_in/sign_in_bloc.dart';
import 'package:academia_app/feature/auth/presentation/bloc/sign_up/sign_up_bloc.dart';
import 'package:academia_app/feature/auth/presentation/bloc/social_auth/social_auth_bloc.dart';
import 'package:academia_app/feature/categories/data/data_sources/remote/category_remote_data_source.dart';
import 'package:academia_app/feature/categories/data/data_sources/remote/category_remote_data_source_impl.dart';
import 'package:academia_app/feature/categories/data/repositories/category_repository_impl.dart';
import 'package:academia_app/feature/categories/domain/repositories/category_repository.dart';
import 'package:academia_app/feature/categories/domain/use_cases/get_categories_use_case.dart';
import 'package:academia_app/feature/categories/presentation/bloc/categories_bloc.dart';
import 'package:academia_app/feature/courses/data/data_sources/remote/course_remote_data_source.dart';
import 'package:academia_app/feature/courses/data/data_sources/remote/course_remote_data_source_impl.dart';
import 'package:academia_app/feature/courses/data/repositories/course_repository_impl.dart';
import 'package:academia_app/feature/courses/domain/repositories/course_repository.dart';
import 'package:academia_app/feature/courses/domain/use_cases/get_courses_usecase.dart';
import 'package:academia_app/feature/courses/presentation/bloc/courses_bloc.dart';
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

  // Categories

  sl.registerLazySingleton<CategoryRemoteDataSource>(
    () => CategoryRemoteDataSourceImpl(sl()),
  );

  sl.registerLazySingleton<CategoryRepository>(
    () => CategoryRepositoryImpl(sl()),
  );

  sl.registerLazySingleton<GetCategoriesUseCase>(
    () => GetCategoriesUseCase(sl()),
  );

  sl.registerFactory<CategoriesBloc>(() => CategoriesBloc(sl()));

  //Course
  sl.registerLazySingleton<CourseRemoteDataSource>(
    () => CourseRemoteDataSourceImpl(sl()),
  );

  sl.registerLazySingleton<CourseRepository>(() => CourseRepositoryImpl(sl()));

  sl.registerLazySingleton<GetCoursesUseCase>(() => GetCoursesUseCase(sl()));

  sl.registerFactory<CoursesBloc>(() => CoursesBloc(sl()));

  // Session

  sl.registerLazySingleton<SessionDataSource>(
    () => SessionDataSourceImpl(sl(), sl()),
  );

  sl.registerLazySingleton<SessionRepository>(
    () => SessionRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<AuthStateChangesUseCase>(
    () => AuthStateChangesUseCase(sl()),
  );

  sl.registerLazySingleton<SignOutUseCase>(() => SignOutUseCase(sl()));

  sl.registerFactory<SessionBloc>(
    () => SessionBloc(authStateChangesUseCase: sl(), signOutUseCase: sl()),
  );
}
