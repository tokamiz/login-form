import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  void validateAndLogin() {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      print('Die Felder "E-Mail" und "Passwort" dürfen nicht leer sein!');
    } else {
      print('Formular ist gültig!');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Login'),
      ),
      body: Center(
        child: SizedBox.expand(
          child: Form(
            child: Column(
              children: [
                TextFormField(
                  controller: emailController,
                  decoration: InputDecoration(
                    hintText: 'deine@email.com',
                    labelText: 'E-Mail',
                    prefixIcon: Icon(Icons.email),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blueGrey, width: 2),
                    ),
                  ),
                  validator: (value) {
                    if (!(value ?? '').contains('@')) {
                      return 'E-Mail muss ein @ enthalten';
                    }
                    return null;
                  },
                  keyboardType: TextInputType.emailAddress,
                ),
                TextFormField(
                  controller: passwordController,
                  decoration: InputDecoration(
                    hintText: 'Dein Passwort',
                    labelText: 'Password',
                    prefixIcon: Icon(Icons.lock),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blueGrey, width: 2),
                    ),
                  ),
                  obscureText: true,
                ),
                ElevatedButton(
                  onPressed: () {
                    print('Email: ' + emailController.text);
                    print('Passwort: ' + passwordController.text);
                    validateAndLogin();
                  },
                  child: Text('Anmelden'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
