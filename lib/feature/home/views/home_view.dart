import 'package:academia_app/core/di/injection_container.dart';
import 'package:academia_app/feature/auth/presentation/bloc/session/session_bloc.dart';
import 'package:academia_app/feature/auth/presentation/bloc/session/session_event.dart';
import 'package:academia_app/feature/categories/presentation/bloc/categories_bloc.dart';
import 'package:academia_app/feature/categories/presentation/bloc/categories_event.dart';
import 'package:academia_app/feature/courses/presentation/bloc/courses_bloc.dart';
import 'package:academia_app/feature/courses/presentation/bloc/courses_event.dart';
import 'package:academia_app/feature/home/presentation/widgets/home_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => sl<CategoriesBloc>()..add(GetCategoriesEvent()),
        ),
        BlocProvider(
          create: (context) => sl<CoursesBloc>()..add(GetCoursesEvent()),
        ),
        BlocProvider(
          create: (context) => sl<SessionBloc>()..add(SessionStarted()),
        ),
      ],
      child: const Scaffold(
        backgroundColor: Color(0xFFF8F8FC),
        body: SafeArea(child: HomeBody()),
      ),
    );
  }
}
