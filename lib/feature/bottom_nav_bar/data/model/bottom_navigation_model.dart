import 'package:academia_app/core/utils/image_app.dart';

class BottomNavigationModel {
  final String selectedIcon;
  final String unSelectedIcon;
  final String title;

  const BottomNavigationModel({
    required this.selectedIcon,
    required this.unSelectedIcon,
    required this.title,
  });
}

List<BottomNavigationModel> bottomNavigationItems = [
  const BottomNavigationModel(
    selectedIcon: ImageApp.homeSelectedIcon,
    unSelectedIcon: ImageApp.homeUnselectedIcon,
    title: 'الرئيسية',
  ),
  const BottomNavigationModel(
    selectedIcon: ImageApp.exploreSelectedIcon,
    unSelectedIcon: ImageApp.exploreUnselectedIcon,
    title: 'استكشاف',
  ),
  const BottomNavigationModel(
    selectedIcon: ImageApp.coursesSelectedIcon,
    unSelectedIcon: ImageApp.coursesUnselectedIcon,
    title: 'كورساتي',
  ),
  const BottomNavigationModel(
    selectedIcon: ImageApp.favoriteSelectedIcon,
    unSelectedIcon: ImageApp.favoriteUnselectedIcon,
    title: 'المفضلة',
  ),
  const BottomNavigationModel(
    selectedIcon: ImageApp.profileSelectedIcon,
    unSelectedIcon: ImageApp.profileUnselectedIcon,
    title: 'حسابي',
  ),
];
