import 'package:flutter/material.dart';
import 'package:my_course_app/ui/main.dart';

import 'home.dart';

class Login extends StatelessWidget {
  //const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Container(
        padding: EdgeInsets.all(24),
        child: Center(
          child: SizedBox(
            child: Column(
              children: [
                Icon(Icons.storefront, size: 48),
                SizedBox(height: 12),
                Text(
                  'Tienda movil',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text('Iniciar sesión'),
                SizedBox(height: 24),
                TextField(
                  decoration: InputDecoration(
                    hintText: "Usuario",
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 12),
                TextField(
                  decoration: InputDecoration(
                    hintText: "Password",
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 46,
                  child: FilledButton(
                    // onPressed: () {
                    //   Navigator.pushReplacement(
                    //       context, MaterialPageRoute(builder: (_) => Home())
                    //   );
                    // },
                    onPressed: () {
                      Navigator.pushReplacementNamed(
                        context,
                        Rutas.home
                      );
                    },

                    child: Text("Ingresar"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
