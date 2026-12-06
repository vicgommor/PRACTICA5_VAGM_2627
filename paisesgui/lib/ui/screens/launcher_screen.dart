import 'package:flutter/material.dart';
import 'package:paisesgui/ui/screens/continentes_screen.dart';

// Creamos un widget con estado
class MyRegisterForm extends StatefulWidget {
  const MyRegisterForm({super.key});

  @override
  MyRegisterFormState createState() {
    return MyRegisterFormState();
  }
}

// Creamos una clase de tipo State
class MyRegisterFormState extends State<MyRegisterForm> {
  // Para esta clase vamos a crear una clave global, de tipo
  // FormState que nos sirva para identificar el widget en
  // el árbol de widgets y por tanto poder validar el formulario.

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _controlador = TextEditingController();
  final TextEditingController _controladorPassword =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(16.0),
            children: <Widget>[
              Column(),
              createEmailFormField(),
              createPasswordFormField(),
              createSubmitButton(context),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    // Inicializamos el texto del controlador
    _controlador.text = "";
  }

  @override
  void dispose() {
    // Liberamos los controladores
    _controlador.dispose();
    _controladorPassword.dispose();
    super.dispose();
  }

  TextFormField createEmailFormField() {
    return TextFormField(
      controller: _controlador,
      validator: (value) {
        if (value?.isEmpty ?? true) {
          return 'La dirección de correo no puede estar vacia';
        }

        final regexCorreo = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

        if (!regexCorreo.hasMatch(value ?? "")) {
          return 'La dirección de correo no es válida';
        }

        return null;
      },
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        icon: const Icon(Icons.email),
        labelText: "Correo electrónico",
      ),
    );
  }

  TextFormField createPasswordFormField() {
    return TextFormField(
      controller: _controladorPassword,
      obscureText: true,
      validator: (value) {
        if (value?.isEmpty ?? true) {
          return 'La contraseña no puede estar vacia';
        }

        return null;
      },
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        icon: const Icon(Icons.lock),
        labelText: "Contraseña",
      ),
    );
  }

  // Botón para enviar el formulario previa validación
  Widget createSubmitButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: ElevatedButton(
        onPressed: () {
          if (_formKey.currentState?.validate() ?? false) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const ContinentesScreen(),
              ),
            );
          }
        },
        child: const Text('iniciar sesión'),
      ),
    );
  }
}
