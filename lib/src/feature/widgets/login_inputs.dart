import 'package:apteka/src/core/router/app_router.gr.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class LoginInputs extends StatelessWidget {
  bool isLogin = false;
  LoginInputs({super.key, required this.isLogin});

  @override
  Widget build(BuildContext context) {
    if (isLogin == true) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Электронная почта"),
          SizedBox(height: 6),
          TextField(
            decoration: InputDecoration(
              hintText: "Введите свою электронную почту",
              
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
          SizedBox(height: 20),
          Text("Пароль"),
          SizedBox(height: 6),
          TextField(
            decoration: InputDecoration(
              labelText: "Пароль",
              hintText: "Введите пароль",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () {},
                child: Text(
                  "Забыли пароль?",
                  style: TextStyle(color: Color(0xFF161B20)),
                ),
              ),
            ],
          ),
          SizedBox(height: 26),
          SizedBox(
            width: double.infinity,
            height: 54,
            child: ElevatedButton(
              onPressed: () {
                context.pushRoute(LoginStatusRoute());
              },
              style: ButtonStyle(
                elevation: WidgetStatePropertyAll(0.0),
                backgroundColor: WidgetStatePropertyAll(Color(0xFF242424)),
                foregroundColor: WidgetStatePropertyAll(Color(0xFFFFFFFF)),
              ),
              child: Text("Войти", style: TextStyle(fontSize: 18)),
            ),
          ),
          SizedBox(height: 20),
          RichText(
            text: TextSpan(
              text: "Еще нет аккаунта? ",
              style: TextStyle(
                color: Color(0xFF6D6D6D),
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
              children: [
                TextSpan(
                  text: "Создать аккаунт",
                  style: TextStyle(
                    color: Color(0xFF161B20),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    decoration: TextDecoration.underline
                  ),
                  recognizer: TapGestureRecognizer()..onTap = () {
                    context.pop();
                    context.pop();
                    context.pushRoute(RegisterRoute());
                  }
                )
              ]
            ),
          ),
        ],
      );
    } else {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Электронная почта"),
          SizedBox(height: 6),
          TextField(
            decoration: InputDecoration(
              hintText: "Введите свою электронную почту",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
          SizedBox(height: 20),
          Text("Пароль"),
          SizedBox(height: 6),
          TextField(
            decoration: InputDecoration(
              hintText: "Введите пароль",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
          SizedBox(height: 10),
          accept(),
          SizedBox(height: 26),
          SizedBox(
            width: double.infinity,
            height: 54,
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
  }
}

Widget accept() {
  return Row(
    children: [
      Checkbox(value: false, onChanged: (ValueKey) {}),
      const Text("Соглашаюсь с условиями использования"),
    ],
  );
}
