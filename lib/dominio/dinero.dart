/// El dinero se mantiene en centavos enteros para evitar errores de redondeo.
String formatearPesos(int centavos) {
  final negativo = centavos < 0;
  final abs = centavos.abs();
  final pesos = (abs ~/ 100).toString();
  final cents = (abs % 100).toString().padLeft(2, '0');
  final conComas = pesos.replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => ',',
  );
  return '${negativo ? '-' : ''}\$$conComas.$cents';
}

/// Convierte montos como `12.5`, `$1,200` o `.5` a centavos enteros.
///
/// Solo admite hasta dos cifras decimales para evitar truncar dinero en silencio.
int pesosACentavos(String texto) {
  final limpio = texto.replaceAll(RegExp(r'[\$,\s]'), '');
  final coincidencia =
      RegExp(r'^(-?)(\d*)(?:\.(\d{0,2}))?$').firstMatch(limpio);
  if (coincidencia == null) {
    throw FormatException('Monto inválido: $texto');
  }

  final pesosTexto = coincidencia.group(2)!;
  final centavosTexto = coincidencia.group(3) ?? '';
  if (pesosTexto.isEmpty && centavosTexto.isEmpty) {
    throw FormatException('Monto inválido: $texto');
  }

  final pesos = pesosTexto.isEmpty ? 0 : int.parse(pesosTexto);
  final centavos = centavosTexto.padRight(2, '0');
  final monto = pesos * 100 + int.parse(centavos);
  return coincidencia.group(1) == '-' ? -monto : monto;
}
