# Punto de venta · Dolores Hidalgo


### Ronda 1 · Dinero

Se conservaron las pruebas del formateador que ya existía y se añadieron conversión de pesos a centavos y rechazo de texto inválido. La fase roja detectó que faltaba la conversión; después se implementó y pasó el grupo.

![Ronda 1, rojo: conversión pendiente](screenshots/ronda1_dinero_rojo.png)

![Ronda 1, verde: pruebas de dinero aprobadas](screenshots/ronda1_dinero_verde.png)

### Ronda 2 · Producto

Se probaron la conversión producto ↔ mapa y la copia con cambios únicamente en los campos indicados.

![Ronda 2, rojo: modelo de producto pendiente](screenshots/ronda2_producto_rojo.png)

![Ronda 2, verde: pruebas de producto aprobadas](screenshots/ronda2_producto_verde.png)

### Ronda 3 · Carrito

#### 3.1 Sumar productos y respetar existencias

![Ronda 3.1, rojo](screenshots/ronda3_carrito_sumar_rojo.png)

![Ronda 3.1, verde](screenshots/ronda3_carrito_sumar_verde.png)

#### 3.2 No exceder existencias

![Ronda 3.2, rojo: límite de existencias](screenshots/ronda3_existencias_rojo.png)

![Ronda 3.2, verde: límite de existencias](screenshots/ronda3_existencias_verde.png)

#### 3.3 Desglosar IVA incluido

La prueba usa una tasa del 16 % y comprueba que subtotal más IVA sea igual al total.

![Ronda 3.3, rojo](screenshots/ronda3_iva_rojo.png)

![Ronda 3.3, verde](screenshots/ronda3_iva_verde.png)

#### 3.4 Cambio, pago insuficiente y carrito vacío

El cálculo de cambio ya estaba implementado al completar el ciclo anterior; se comprobó junto con el rechazo de pago insuficiente y de carrito vacío, sin provocar un rojo artificial.

![Ronda 3.4, pruebas aprobadas](screenshots/ronda3_carrito_cambio_verde.png)

### Ronda 4 · SQLite y repositorio de productos

Se añadieron pruebas para guardar y buscar un producto, y para rechazar códigos duplicados.

![Ronda 4, rojo](screenshots/ronda4_productos_rojo.png)

![Ronda 4, verde](screenshots/ronda4_productos_verde.png)

### Ronda 5 · Repositorio de ventas

#### 5.1 Cobro, registro de venta y descuento de inventario

![Ronda 5.1, rojo](screenshots/ronda5_cobro_rojo.png)

![Ronda 5.1, verde](screenshots/ronda5_cobro_verde.png)

#### 5.2 Fallo de cobro sin modificar inventario

La validación del pago se había agregado durante el ciclo de carrito; se comprobó que un pago insuficiente no descuente existencias.

![Ronda 5.2, prueba aprobada](screenshots/ronda5_pago_corto_verde.png)

#### 5.3 Corte del día y alerta de bajo inventario

![Ronda 5.3, pruebas aprobadas](screenshots/ronda5_corte_alerta_verde.png)

### Ronda 6 · Presentación y pantalla de caja

El ViewModel carga el catálogo, agrega dos unidades, cobra con 100 pesos, muestra 50 pesos de cambio y limpia el carrito. La prueba también confirma el descuento de dos unidades. La ejecución completa volvió a aprobar las 18 pruebas.

![Ronda 6, suite completa aprobada](screenshots/ronda6_suite_completa_verde.png)

La comprobación manual en Windows repitió el flujo con dos nieves de limón: total de $50.00, IVA incluido de $6.90 y cambio de $50.00. Después del cobro, la pantalla mostró el carrito vacío y 38 unidades disponibles.

![Ronda 6, pantalla de caja después del cobro manual](screenshots/ronda6_prueba_manual.png)

## Referencias

- Manual TDD de Punto de Venta proporcionado para el proyecto.
- [Repositorio de referencia y organización de evidencias](https://github.com/Oswaldo2518/punto_venta_dolores).
- [README del repositorio de referencia](https://github.com/Oswaldo2518/punto_venta_dolores/blob/main/README.md).
