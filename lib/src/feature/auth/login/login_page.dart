import 'package:apteka/src/feature/widgets/login_inputs.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

@RoutePage()
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Center(
            child: Column(
              children: [
                Spacer(flex: 2,),
                Text("Вход", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF000000)),),
                SizedBox(height: 20,),
                LoginInputs(isLogin: true,),
                Spacer(flex: 5,),
              ],
            ),
          ),
        ) 
      )
    );
  }
}