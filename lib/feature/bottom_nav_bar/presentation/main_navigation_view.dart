import 'package:academia_app/feature/bottom_nav_bar/presentation/cubit/bottom_nav_cubit.dart';
import 'package:academia_app/feature/bottom_nav_bar/presentation/widgets/custom_bottom_nav_bar.dart';
import 'package:academia_app/feature/home/views/home_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MainNavigationView extends StatelessWidget {
  const MainNavigationView({super.key});

  static const mainNavigationRoute = 'main_navigation';

  final List<Widget> _pages = const [
    HomeView(),
    Center(child: Text('استكشاف')),
    Center(child: Text('كورساتي')),
    Center(child: Text('المفضلة')),
    Center(child: Text('حسابي')),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => BottomNavCubit(),
      child: BlocBuilder<BottomNavCubit, int>(
        builder: (context, currentIndex) {
          return Scaffold(
            body: IndexedStack(index: currentIndex, children: _pages),
            bottomNavigationBar: CustomBottomNavBar(
              currentIndex: currentIndex,
              onItemSelected: (index) {
                context.read<BottomNavCubit>().changeIndex(index);
              },
            ),
          );
        },
      ),
    );
  }
}
