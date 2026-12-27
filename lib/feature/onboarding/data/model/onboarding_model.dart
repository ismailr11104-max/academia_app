import 'package:academia_app/core/utils/image_app.dart';

class OnboardingModel {
  final String image;
  final String title;
  final String description;

  OnboardingModel({
    required this.image,
    required this.title,
    required this.description,
  });
}

List<OnboardingModel> onboardingList = [
  OnboardingModel(
    image: ImageApp.onboardingImage1,
    title: 'اكتشف عالماً من المعرفة',
    description: 'اكتشف آلاف الدورات المصمَّمة لمساعدتك على تعلّم مهارات جديدة وتحقيق أهدافك.',
  ),
  OnboardingModel(
    image: ImageApp.onboardingImage2,
    title: 'تعلّم من أفضل المدرّبين',
    description:
        'اكتسب معرفة قيّمة وخبرة عملية من مدرّبين محترفين من حول العالم.',
  ),
  OnboardingModel(
    image: ImageApp.onboardingImage3,
    title: 'حقّق أهدافك التعليمية',
    description: 'تابع تقدّمك، وأكمل اختبارات ممتعة، واحتفل بكل إنجاز في رحلتك التعليمية.',
  ),
];
