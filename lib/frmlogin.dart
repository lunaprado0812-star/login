import 'package:flutter/material.dart';

class FrmLogin extends StatefulWidget {
  const FrmLogin({super.key});

  @override
  State<FrmLogin> createState() => _FrmLoginState();
}

class _FrmLoginState extends State<FrmLogin> {
  final _formKey = GlobalKey<FormState>();

  final _txtCorreo = TextEditingController();
  final _txtPassword = TextEditingController();

  final _emailRegex = RegExp(
    r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$',
  );

  bool _ocultarPassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("INICIAR SESIÓN"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const Icon(Icons.lock, size: 100, color: Colors.blue),

              const SizedBox(height: 20),

              TextFormField(
                controller: _txtCorreo,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: "Correo electrónico",
                  hintText: "ejemplo@gmail.com",
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Ingrese su correo";
                  }
                  if (!_emailRegex.hasMatch(value)) {
                    return "Correo no válido";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: _txtPassword,
                obscureText: _ocultarPassword,
                decoration: InputDecoration(
                  labelText: "Contraseña",
                  prefixIcon: const Icon(Icons.lock),
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _ocultarPassword
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        _ocultarPassword = !_ocultarPassword;
                      });
                    },
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Ingrese la contraseña";
                  }
                  if (value.length < 6) {
                    return "Mínimo 6 caracteres";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 25),

              ElevatedButton.icon(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Inicio de sesión correcto"),
                      ),
                    );
                  }
                },
                icon: const Icon(Icons.login),
                label: const Text("Iniciar sesión"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
