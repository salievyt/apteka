import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';

@RoutePage()
class LoginStatusPage extends StatelessWidget {
  const LoginStatusPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Spacer(),
        
              SizedBox(
                width: 220,
                height: 220,
                child: CircleAvatar(
                  backgroundColor: Color(0xFF000000),
                  child: SizedBox(
                    width: 80,
                    child: Image.asset("assets/images/tick.png"),
                  ),
                ),
              ),
              SizedBox(height: 40),
              Text("Приветствуем Вас!", style: TextStyle(fontSize: 24)),
              Text(
                "Вы успешно авторизовались и вошли в систему!",
                style: TextStyle(fontSize: 14),
                textAlign: TextAlign.center,
              ),
              Spacer(),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: () {
        
                  },
                  style: ButtonStyle(
                    elevation: WidgetStatePropertyAll(0.0),
                    backgroundColor: WidgetStatePropertyAll(Color(0xFF242424)),
                    foregroundColor: WidgetStatePropertyAll(Color(0xFFFFFFFF)),
                  ),
                  child: Text("На главную страницу", style: TextStyle(fontSize: 18)),
                ),
              ),
              Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
