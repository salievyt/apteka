class OnboardingItem {
  final String title;
  final String description;
  final String illustrationType;

  const OnboardingItem({
    required this.title,
    required this.description,
    required this.illustrationType,
  });
}

const List<OnboardingItem> onboardingItems = [
  OnboardingItem(
    title: 'Найди лекарства',
    description:
        'С легкостью найдите необходимые вам лекарства в различных зарегистрированных аптеках, где бы вы ни находились.',
    illustrationType: 'pill',
  ),
  OnboardingItem(
    title: 'ВЫБЕРИ АПТЕКУ',
    description:
        'Pick the pharmacy that suits you best. We have got trusted options and reliable options in our network.',
    illustrationType: 'pharmacy',
  ),
  OnboardingItem(
    title: 'Создать свой профиль\nсейчас!',
    description:
        'Создайте личный профиль, чтобы сохранять свои заказы, отслеживать доставку и получать персональные предложения.',
    illustrationType: 'profile',
  ),
];
