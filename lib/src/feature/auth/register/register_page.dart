import 'package:apteka/src/core/router/app_router.gr.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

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
                Spacer(flex: 1),
                header(),
                SizedBox(height: 32),
                body(context),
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

Widget body(BuildContext context) {
  return Column(
    children: [
      TextField(
        decoration: InputDecoration(
          labelText: "Электронная почта",
          hintText: "Введите свою электронную почту",
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
        ),
      ),
      SizedBox(height: 20),
      TextField(
        decoration: InputDecoration(
          labelText: "Пароль",
          hintText: "Введите пароль",
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
        ),
      ),
      SizedBox(height: 10),
      accept(),
      SizedBox(height: 26),
      SizedBox(
        width: double.infinity,
        height: 50,
        child: ElevatedButton(
          onPressed: () {
            context.pushRoute(LoginRoute());
          },
          style: ButtonStyle(
            elevation: WidgetStatePropertyAll(0.0),
            backgroundColor: WidgetStatePropertyAll(Color(0xFF242424)),
            foregroundColor: WidgetStatePropertyAll(Color(0xFFFFFFFF)),
          ),
          child: Text("Зарегистрироваться", style: TextStyle(fontSize: 18)),
        ),
      ),
    ],
  );
}

Widget accept() {
  return Row(
    children: [
      Checkbox(value: false, onChanged: (ValueKey) {}),
      const Text("Соглашаюсь с условиями использования"),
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
          ElevatedButton(
            onPressed: () {}, 
            style: ButtonStyle(
                elevation: WidgetStatePropertyAll(0.0),
                backgroundColor: WidgetStatePropertyAll(Color(0xFF242424)),
                foregroundColor: WidgetStatePropertyAll(Color(0xFFFFFFFF)),
            ),
            
            child: Text("Google"),
          ),
          SizedBox(width: 30),
          ElevatedButton(
            onPressed: () {}, 
            style: ButtonStyle(
                elevation: WidgetStatePropertyAll(0.0),
                backgroundColor: WidgetStatePropertyAll(Color(0xFF242424)),
                foregroundColor: WidgetStatePropertyAll(Color(0xFFFFFFFF)),
            ),
            child: Text("FaceBook"),
            
          ),
        ],
      ),
    ],
  );
}
