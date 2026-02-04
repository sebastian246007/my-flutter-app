import 'package:flutter/material.dart';
import 'package:my_course_app/ui/main.dart';
import 'package:my_course_app/ui/view_model/home_viewmodel.dart';
import '../domain/ItemProducto.dart';
import 'login.dart';

class Home extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // final listItem = <ItemTienda>[
    //   ItemTienda(),
    //   ItemTienda(),
    //   ItemTienda(),
    //   ItemTienda(),
    //   ItemTienda(),
    //   ItemTienda(),
    // ];
    final homevm = HomeViewmodel();

    final listItem =homevm.getItemProductos();

    return Material(
      child: Container(
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: const Text(
                      "Productos",
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, Rutas.login);
                    },
                    child: const Text("Cerrar sesión"),
                  ),
                ],
              ),

              ...listItem.map((e) => ItemTienda(item: e)),
            ],
          ),
        ),
      ),
    );
  }
}

class ItemTienda extends StatelessWidget {

  final ItemProducto item;

  const ItemTienda({super.key, required this.item}) ;


  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        children: [
          //const Icon(Icons.storefront, size: 48),
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.network(
            item.urlImage,
              width: 64,
              height: 64,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(width: 4),

                Text(
                  item.description,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(width: 12),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
