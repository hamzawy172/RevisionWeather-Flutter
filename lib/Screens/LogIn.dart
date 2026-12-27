import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reviosion_1/Providers/Auth_Provider.dart';
import 'package:reviosion_1/Screens/Home_Page.dart';
import 'package:reviosion_1/Screens/LogIn.dart';
import 'package:reviosion_1/Screens/SignUp.dart';
import 'package:reviosion_1/Widgets/Custom_Field.dart';

class Login extends StatelessWidget {
  Login({super.key});
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final providerObject = Provider.of<AuthProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Login",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 25,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepOrange,
      ),
      body: Center(
        child: Form(
          key: formKey,
          child: Column(
            children: [
              SizedBox(height: 25),
              CircleAvatar(child: Icon(Icons.laptop, size: 50), radius: 60),
              SizedBox(height: 25),
              SizedBox(height: 10),
              CustomField(
                controller: emailController,
                validator: (p0) {
                  if (p0 == null || !p0.contains("@") || p0.isEmpty) {
                    return "enter valid email";
                  }
                },
                label: "email",
                prefixIcon: Icon(Icons.email),
              ),

              SizedBox(height: 10),
              CustomField(
                controller: passwordController,
                validator: (p0) {
                  if (p0 == null || p0.isEmpty) {
                    return "enter valid password";
                  }
                },
                label: "password",
                prefixIcon: Icon(Icons.password),
                suffixIcon: Icon(Icons.visibility_off),
              ),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: () async {
                  if (formKey.currentState!.validate()) {
                    await providerObject.loginprovider(
                      email: emailController.text,
                      password: passwordController.text,
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(providerObject.loginModel?.mssage ?? ""),
                      ),
                    );
                    if (providerObject.loginModel!.status == true) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => HomePage()),
                      );
                    }
                  }
                },
                child: Text("Login"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Dont have account ?"),
                  TextButton(
                    onPressed: () {
                      MaterialPageRoute(builder: (context) => Signup());
                    },
                    child: Text("Login"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
