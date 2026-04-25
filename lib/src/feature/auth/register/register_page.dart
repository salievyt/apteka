import 'package:apteka/src/core/router/app_router.gr.dart';
import 'package:apteka/src/feature/widgets/login_inputs.dart';
import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';

@RoutePage()
class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Center(
            child: Column(
              children: [
                header(),
                SizedBox(height: 32),
                LoginInputs(isLogin: false),
                Spacer(flex: 16),
                footer(),
                Spacer(flex: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget header() {
  return Column(
    children: [
      // Row(
      //   mainAxisAlignment: MainAxisAlignment.end,
      //   children: [
      //     const Text(
      //       "Вход",
      //       style: TextStyle(
      //         fontSize: 18,
      //         color: Color.fromARGB(100, 0, 0, 0),
      //       ),
      //       )
      //   ],
      // ),
      SizedBox(height: 40),
      SizedBox(
        width: 108,
        height: 108,
        child: Image.asset("assets/images/logo.png"),
      ),
      const SizedBox(height: 10),
      Text(
        "Регистрация",
        style: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: Color(0xFF000000),
        ),
      ),
    ],
  );
}

Widget footer() {
  return Column(
    children: [
      Text(
        "Зарегистрироваться с помощью",
        style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
      ),
      SizedBox(height: 20),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          OutlinedButton.icon(
            onPressed: () {
              // Ваша логика при нажатии
            },
            // Иконка (можно использовать Image.network или Image.asset)
            icon: Image.asset('assets/images/google.png', height: 24),
            label: Text(
              'Google',
              style: TextStyle(
                color: Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            style: OutlinedButton.styleFrom(
              side: BorderSide(
                color: Colors.black,
                width: 1,
              ), // Цвет и толщина рамки
              shape: StadiumBorder(), // Закругленные края (форма стадиона)
              padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
            ),
          ),
          SizedBox(width: 30),
          OutlinedButton.icon(
            onPressed: () {
              // Ваша логика при нажатии
            },
            // Иконка (можно использовать Image.network или Image.asset)
            icon: Image.asset('assets/images/facebook.png', height: 24),
            label: Text(
              'Facebook',
              style: TextStyle(
                color: Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            style: OutlinedButton.styleFrom(
              side: BorderSide(
                color: Colors.black,
                width: 1,
              ), // Цвет и толщина рамки
              shape: StadiumBorder(), // Закругленные края (форма стадиона)
              padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
            ),
          ),
        ],
      ),
    ],
  );
}
