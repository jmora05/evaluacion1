import 'dart:io';

void main() {
  Map<int, Map<String, dynamic>> productos = {};
  bool salir = false;

  while (!salir) {
    print('\n=== Menú Principal ===');
    print('1. Agregar producto');
    print('2. Listar productos');
    print('3. Actualizar producto');
    print('4. Eliminar producto');
    print('5. Salir');
    print('Seleccione una opción: ');
    String? opcion = stdin.readLineSync();

    switch (opcion) {
      case '1':
        agregarProducto(productos);
        break;
      case '2':
        listarProductos(productos);
        break;
      case '3':
        actualizarProducto(productos);
        break;
      case '4':
        eliminarProducto(productos);
        break;
      case '5':
        salir = true;
        print('Saliendo del programa...');
        break;
      default:
        print('Opción no válida. Intente de nuevo.');
    }
  }
}

// =================== AGREGAR ===================
void agregarProducto(Map<int, Map<String, dynamic>> productos) {
  stdout.write('Ingrese el código del producto: ');
  String? codigoStr = stdin.readLineSync();

  if (codigoStr == null || codigoStr.trim().isEmpty) {
    print('El código no puede estar vacío.');
    return;
  }

  int codigo = int.parse(codigoStr);

  if (productos.containsKey(codigo)) {
    print('Ya existe un producto con ese código.');
    return;
  }

  stdout.write('Ingrese el nombre del producto: ');
  String? nombre = stdin.readLineSync();

  if (nombre == null || nombre.trim().isEmpty) {
    print('El nombre no puede estar vacío.');
    return;
  }

  stdout.write('Ingrese el precio del producto: ');
  double? precio = double.tryParse(stdin.readLineSync() ?? '');
  if (precio == null) {
    print('Precio inválido.');
    return;
  }

  stdout.write('Ingrese la cantidad: ');
  int? cantidad = int.tryParse(stdin.readLineSync() ?? '');
  if (cantidad == null) {
    print('Cantidad inválida.');
    return;
  }

  productos[codigo] = {
    'nombre': nombre,
    'precio': precio,
    'cantidad': cantidad,
  };

  print('✅ Producto agregado correctamente.');
}

// =================== LISTAR ===================
void listarProductos(Map<int, Map<String, dynamic>> productos) {
  if (productos.isEmpty) {
    print('No hay productos para mostrar.');
    return;
  }

  print('\n=== Lista de Productos ===');
  productos.forEach((codigo, detalles) {
    print(
      'Código: $codigo | Nombre: ${detalles['nombre']} | Precio: \$${detalles['precio']} | Cantidad: ${detalles['cantidad']}',
    );
  });
}

// =================== ACTUALIZAR ===================
void actualizarProducto(Map<int, Map<String, dynamic>> productos) {
  if (productos.isEmpty) {
    print('No hay productos para actualizar.');
    return;
  }

  listarProductos(productos);
  print('Ingrese el código del producto a actualizar: ');
  int? codigo = int.tryParse(stdin.readLineSync() ?? '');

  if (codigo == null || !productos.containsKey(codigo)) {
    print('Código no válido o producto no encontrado.');
    return;
  }

  print('Nuevo nombre (deje vacío para no cambiar): ');
  String? nuevoNombre = stdin.readLineSync();

  print('Nuevo precio (deje vacío para no cambiar): ');
  String? precioStr = stdin.readLineSync();

  print('Nueva cantidad (deje vacío para no cambiar): ');
  String? cantidadStr = stdin.readLineSync();

  if (nuevoNombre != null && nuevoNombre.trim().isNotEmpty) {
    productos[codigo]!['nombre'] = nuevoNombre;
  }
  if (precioStr != null && precioStr.trim().isNotEmpty) {
    productos[codigo]!['precio'] = double.parse(precioStr);
  }
  if (cantidadStr != null && cantidadStr.trim().isNotEmpty) {
    productos[codigo]!['cantidad'] = int.parse(cantidadStr);
  }

  print('✅ Producto actualizado correctamente.');
}

// =================== ELIMINAR ===================
void eliminarProducto(Map<int, Map<String, dynamic>> productos) {
  if (productos.isEmpty) {
    print('No hay productos para eliminar.');
    return;
  }

  listarProductos(productos);
  print('Ingrese el código del producto a eliminar: ');
  int? codigo = int.tryParse(stdin.readLineSync() ?? '');

  if (codigo == null || !productos.containsKey(codigo)) {
    print('Código no válido o producto no encontrado.');
    return;
  }

  productos.remove(codigo);
  print('🗑️ Producto eliminado correctamente.');
}
