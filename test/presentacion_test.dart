import 'package:flutter_test/flutter_test.dart';
import 'package:punto_venta_dolores/datos/base_datos.dart';
import 'package:punto_venta_dolores/datos/repositorio_productos.dart';
import 'package:punto_venta_dolores/datos/repositorio_ventas.dart';
import 'package:punto_venta_dolores/presentacion/caja_viewmodel.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;

  test('ViewModel carga catálogo y completa el cobro', () async {
    final db = await BaseDatos.abrir(ruta: inMemoryDatabasePath);
    final productos = RepositorioProductos(db);
    await productos.sembrarEjemplos();
    final vm = CajaViewModel(productos, RepositorioVentas(db));

    try {
      await vm.cargar();
      final nieve =
          vm.catalogo.firstWhere((producto) => producto.codigo == 'NV-001');
      vm.agregar(nieve);
      vm.agregar(nieve);

      expect(vm.carrito.lineas.single.cantidad, 2);
      expect(await vm.cobrar('100'), isTrue);
      expect(vm.mensaje, 'Cambio: \$50.00');
      expect(vm.ultimaVenta?.cambioCentavos, 5000);
      expect(vm.carrito.estaVacio, isTrue);
      expect((await productos.buscarPorCodigo('NV-001'))!.existencias, 38);
    } finally {
      vm.dispose();
      await db.close();
    }
  });
}
