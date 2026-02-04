import '../../domain/ItemProducto.dart';

class HomeViewmodel {
  List<ItemProducto> getItemProductos() {
    final listItem = <ItemProducto>[
      ItemProducto(
        "Product 1",
        "Product detail Product",
        "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?q=80&w=1000",
      ),
      ItemProducto(
        "Product 2",
        "Product detail Product",
        "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?q=80&w=1000",
      ),
      ItemProducto(
        "Product 3",
        "Product detail Product",
        "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?q=80&w=1000",
      ),
      ItemProducto(
        "Product 4",
        "Product detail Product",
        "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?q=80&w=1000",
      ),
    ];
    return listItem;

  }
}
