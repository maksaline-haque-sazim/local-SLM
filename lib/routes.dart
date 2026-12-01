import 'package:flutter_getx_starter_template/features/auth/login/bindings/login_binding.dart';
import 'package:flutter_getx_starter_template/features/auth/login/pages/login_page.dart';
import 'package:flutter_getx_starter_template/features/auth/sign_up/bindings/sign_up_binding.dart';
import 'package:flutter_getx_starter_template/features/auth/sign_up/pages/sign_up_page.dart';
import 'package:flutter_getx_starter_template/features/chat/bindings/chat_binding.dart';
import 'package:flutter_getx_starter_template/features/chat/pages/chat_page.dart';
import 'package:flutter_getx_starter_template/features/products/bindings/create_product_binding.dart';
import 'package:flutter_getx_starter_template/features/products/pages/create_product_page.dart';
import 'package:flutter_getx_starter_template/features/settings/pages/about_page.dart';
import 'package:flutter_getx_starter_template/features/shell/bindings/shell_binding.dart';
import 'package:flutter_getx_starter_template/features/shell/pages/shell_page.dart';
import 'package:flutter_getx_starter_template/shared/middleware/auth_middleware.dart';
import 'package:get/get.dart';

class Routes {
  static const String home = '/home';
  static const String chat = '/chat';
  static const String login = '/login';
  static const String signUp = '/sign-up';
  static const String about = '/about';
  static const String createProduct = '/products/create';
}

class AppPages {
  static final pages = [
    GetPage(
      name: Routes.login,
      page: () => const LoginPage(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: Routes.signUp,
      page: () => const SignUpPage(),
      binding: SignUpBinding(),
    ),
    GetPage(
      name: Routes.home,
      page: () => const ShellPage(),
      binding: ShellBinding(),
      middlewares: [AuthMiddleware(isAuthRequired: false)],
    ),
    GetPage(
      name: Routes.chat,
      page: () => const ChatPage(),
      binding: ChatBinding(),
      middlewares: [AuthMiddleware(isAuthRequired: false)],
    ),
    GetPage(
      name: Routes.about,
      page: () => const AboutPage(),
      middlewares: [AuthMiddleware(isAuthRequired: false)],
    ),
    GetPage(
      name: Routes.createProduct,
      page: () => const CreateProductPage(),
      binding: CreateProductBinding(),
      middlewares: [AuthMiddleware(isAuthRequired: false)],
    ),
  ];
}
