import 'package:flutter_test/flutter_test.dart';
import 'package:punto_venta_dolores/datos/base_datos.dart';
import 'package:punto_venta_dolores/datos/repositorio_productos.dart';
import 'package:punto_venta_dolores/datos/repositorio_ventas.dart';
import 'package:punto_venta_dolores/dominio/carrito.dart';
import 'package:punto_venta_dolores/dominio/excepciones.dart';
import 'package:punto_venta_dolores/dominio/producto.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;

  late Database db;
  late RepositorioProductos productos;
  late RepositorioVentas ventas;

  setUp(() async {
    db = await BaseDatos.abrir(ruta: inMemoryDatabasePath);
    productos = RepositorioProductos(db);
    ventas = RepositorioVentas(db);
    await productos.agregar(const Producto(
      codigo: 'NV-001',
      nombre: 'Nieve de limón',
      precioCentavos: 2500,
      existencias: 5,
    ));
  });

  tearDown(() async {
    await db.close();
  });

  test('guarda y busca producto', () async {
    final producto = await productos.buscarPorCodigo('NV-001');
    expect(producto!.nombre, 'Nieve de limón');
    expect(producto.id, isNotNull);
  });

  test('código duplicado lanza excepción de dominio', () async {
    await expectLater(
      productos.agregar(const Producto(
        codigo: 'NV-001',
        nombre: 'Otra',
        precioCentavos: 100,
        existencias: 1,
      )),
      throwsA(isA<CodigoDuplicadoException>()),
    );
  });

  test('cobrar descuenta inventario y registra venta', () async {
    final producto = (await productos.buscarPorCodigo('NV-001'))!;
    final carrito = Carrito()..agregar(producto, cantidad: 2);
    final venta = await ventas.cobrar(carrito, 10000);

    expect(venta.cambioCentavos, 5000);
    expect((await productos.buscarPorCodigo('NV-001'))!.existencias, 3);
  });

  test('si falla el cobro NO se descuenta inventario', () async {
    final producto = (await productos.buscarPorCodigo('NV-001'))!;
    final carrito = Carrito()..agregar(producto, cantidad: 2);

    await expectLater(
      ventas.cobrar(carrito, 100),
      throwsA(isA<PagoInsuficienteException>()),
    );
    expect((await productos.buscarPorCodigo('NV-001'))!.existencias, 5);
  });

  test('corte del día suma ventas de hoy', () async {
    final producto = (await productos.buscarPorCodigo('NV-001'))!;
    await ventas.cobrar(Carrito()..agregar(producto), 2500);
    await ventas.cobrar(Carrito()..agregar(producto, cantidad: 2), 5000);

    final resumen = await ventas.corteDelDia(DateTime.now());
    expect(resumen.numeroVentas, 2);
    expect(resumen.totalCentavos, 7500);
  });

  test('bajo inventario alerta', () async {
    expect((await productos.bajoInventario()).length, 1);
  });
}
