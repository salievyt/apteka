import 'package:apteka/src/core/router/app_router.gr.dart';
import 'package:apteka/src/feature/widgets/illustrations/pharmacy_illustration.dart';
import 'package:apteka/src/feature/widgets/illustrations/pill_illustration.dart';
import 'package:apteka/src/feature/widgets/illustrations/profile_illustration.dart';
import 'package:apteka/src/feature/widgets/primary_button.dart';
import 'package:apteka/src/feature/widgets/secondary_button.dart';
import 'package:apteka/src/model/onboarding_item.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

@RoutePage()
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  static const Color accentColor = Color(0xFF8BC53F);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onContinue() {
    if (_currentPage < onboardingItems.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  Widget _buildIllustration(String type) {
    switch (type) {
      case 'pill':
        return const PillIllustration();
      case 'pharmacy':
        return const PharmacyIllustration();
      case 'profile':
        return const ProfileIllustration();
      default:
        return const SizedBox.shrink();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLastPage = _currentPage == onboardingItems.length - 1;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 24),
            SmoothPageIndicator(
              controller: _controller,
              count: onboardingItems.length,
              effect: const ExpandingDotsEffect(
                dotHeight: 4,
                dotWidth: 22,
                spacing: 6,
                expansionFactor: 1.6,
                activeDotColor: accentColor,
                dotColor: Color(0xFFE0E0E0),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _controller,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemCount: onboardingItems.length,
                itemBuilder: (context, index) {
                  final item = onboardingItems[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      children: [
                        const SizedBox(height: 40),
                        Text(
                          item.title,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF1A1A1A),
                            height: 1.2,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          item.description,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 15,
                            color: Color(0xFF7A7A7A),
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 24),
                        Expanded(child: _buildIllustration(item.illustrationType)),
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
              child: isLastPage
                  ? Column(
                      children: [
                        PrimaryButton(
                          label: 'Зарегистрироваться',
                          onPressed: () {
                            context.pushRoute(RegisterRoute());
                          },
                        ),
                        const SizedBox(height: 12),
                        SecondaryButton(
                          label: 'Позже',
                          onPressed: () {},
                        ),
                      ],
                    )
                  : PrimaryButton(
                      label: 'Продолжить',
                      onPressed: _onContinue,
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
