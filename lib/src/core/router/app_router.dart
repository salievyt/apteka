import 'package:apteka/src/core/router/app_router.gr.dart';
import 'package:auto_route/auto_route.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: RegisterRoute.page, path: '/register'),
    AutoRoute(page: LoginRoute.page, path: '/login'),
    AutoRoute(page: LoginStatusRoute.page, path: '/status'),
    AutoRoute(page: OnboardingRoute.page, path: '/onboarding'),
    AutoRoute(page: Bio1.page, path: '/bio:1'),
    AutoRoute(page: HomeRoute.page, path: '/home'),
    AutoRoute(page: ProfileRoute.page, path: '/profile'),
    AutoRoute(page: SettingsRoute.page, path: '/settings'),
    AutoRoute(page: SplashRoute.page,initial: true, path: '/splash'),
    AutoRoute(page: ChatsRoute.page, path: '/chats'),
    AutoRoute(page: ChatRoute.page, path: '/chats/:path'),
    AutoRoute(page: ProductRoute.page, path: '/product/:path'),
    AutoRoute(page: CartRoute.page, path: '/cart')
  ];
}
