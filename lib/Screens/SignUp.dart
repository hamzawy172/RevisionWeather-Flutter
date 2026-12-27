import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reviosion_1/Providers/Auth_Provider.dart';
import 'package:reviosion_1/Screens/LogIn.dart';
import 'package:reviosion_1/Widgets/Custom_Field.dart';

class Signup extends StatelessWidget {
  Signup({super.key});
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final providerObject = Provider.of<AuthProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "SignUp",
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
              CircleAvatar(child: Icon(Icons.person_add, size: 50), radius: 60),
              SizedBox(height: 25),
              CustomField(
                controller: nameController,
                validator: (p0) {
                  if (p0 == null || p0.isEmpty) {
                    return "fill data";
                  }
                },
                label: "name",
                prefixIcon: Icon(Icons.person),
              ),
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
                controller: phoneController,
                validator: (p0) {
                  if (p0 == null || p0.isEmpty) {
                    return "enter valid phone";
                  }
                },
                label: "phone",
                prefixIcon: Icon(Icons.phone),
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
                    await providerObject.rigsterprovider(
                      name: nameController.text,
                      email: emailController.text,
                      phone: phoneController.text,
                      password: passwordController.text,
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          providerObject.rigsterModel?.mssage ?? "",
                        ),
                      ),
                    );
                    if (providerObject.rigsterModel!.status == true) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Login()),
                      );
                    }
                  }
                },
                child: Text("SignUp"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Already have account ?"),
                  TextButton(
                    onPressed: () {
                      MaterialPageRoute(builder: (context) => Login());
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
