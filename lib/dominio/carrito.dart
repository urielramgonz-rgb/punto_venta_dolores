import 'excepciones.dart';
import 'producto.dart';

class LineaCarrito {
  final Producto producto;
  int cantidad;

  LineaCarrito(this.producto, this.cantidad);

  int get importeCentavos => producto.precioCentavos * cantidad;
}

class Carrito {
  /// IVA en porcentaje entero (16 = 16%).
  final int tasaIva;
  final Map<String, LineaCarrito> _lineas = {};

  Carrito({this.tasaIva = 16});

  List<LineaCarrito> get lineas => _lineas.values.toList();
  bool get estaVacio => _lineas.isEmpty;

  void agregar(Producto producto, {int cantidad = 1}) {
    final actual = _lineas[producto.codigo]?.cantidad ?? 0;
    if (actual + cantidad > producto.existencias) {
      throw ExistenciasInsuficientesException(
        producto.nombre,
        producto.existencias,
      );
    }

    final existente = _lineas[producto.codigo];
    if (existente != null) {
      existente.cantidad += cantidad;
    } else {
      _lineas[producto.codigo] = LineaCarrito(producto, cantidad);
    }
  }

  void quitar(String codigo) => _lineas.remove(codigo);

  void vaciar() => _lineas.clear();

  /// Los precios ya incluyen IVA: se desglosa el impuesto del total.
  int get totalCentavos =>
      _lineas.values.fold(0, (total, linea) => total + linea.importeCentavos);

  int get subtotalCentavos => totalCentavos - ivaCentavos;

  /// IVA incluido: total × tasa / (100 + tasa), redondeado a centavos.
  int get ivaCentavos =>
      (totalCentavos * tasaIva + (100 + tasaIva) ~/ 2) ~/ (100 + tasaIva);

  int cambio(int pagoCentavos) {
    if (estaVacio) throw CarritoVacioException();
    if (pagoCentavos < totalCentavos) {
      throw PagoInsuficienteException(totalCentavos - pagoCentavos);
    }
    return pagoCentavos - totalCentavos;
  }
}
