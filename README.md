# Gestor de Inversiones

Aplicación personal para gestionar carteras de inversión y movimientos de capital de forma unificada.  
El proyecto se encuentra actualmente en **fase de definición funcional y diseño** antes de iniciar la implementación del MVP.

## Objetivo

Llevar un registro centralizado de inversiones y movimientos de capital procedentes de distintos brókers en una sola aplicación, permitiendo consultar tanto una **visión global consolidada** como el detalle de **cada cuenta de forma independiente**.

## Alcance por versiones (Roadmap)

### `v0.1 - MVP` (Núcleo mínimo funcional)
- Decisión de plataforma y stack tecnológico de la v1.
- Diseño del modelo de datos y pantallas principales.
- Gestión de brókers/cuentas y activos (acciones, ETF, bonos, efectivo y otros).
- Registro manual de operaciones de compra/venta con precio de compra manual.
- Cálculo automático del **Precio Medio Ponderado (PMP)** en ventas.
- Consulta y filtrado básico del histórico de operaciones.

### `v0.2 - Dividendos y Métricas`
- Efectivo separado por divisas y por cuentas/brókers, con vista de efectivo global.
- Visión consolidada frente a visión por cuenta.
- Registro de dividendos cobrados (bruto, retenciones, gastos y neto) y previsión/calendario mensual y anual de dividendos futuros.
- Edición y anulación de operaciones conservando la trazabilidad.
- Valoración actual de activos, comisiones y análisis de cartera.

### `v1.0 - Seguridad y Extras`
- Copias de seguridad, exportación y restauración con cifrado.
- Mecanismo de bloqueo/PIN de la aplicación.
- Mejoras futuras: conversión multidivisa histórica, operaciones corporativas, métricas avanzadas (TWR/XIRR), módulo fiscal FIFO e importación CSV/Excel.

## Documentación

- [Especificación funcional](docs/especificacion-funcional.md): descripción estructurada de los requisitos funcionales (`FR1`–`FR13`), requisitos no funcionales (`NFR`) y decisiones pendientes.
- [Issues del proyecto](https://github.com/dan99fraga/gestor-inversiones/issues): seguimiento detallado por etiquetas e hitos (*Milestones*).

## Seguimiento del trabajo

Las tareas y decisiones se organizan en **GitHub Issues** (agrupadas en Milestones) y en el tablero **Gestión de inversiones** de **GitHub Projects**, siguiendo el flujo:

`Ideas` → `Por definir` → `Priorizado` → `En curso` → `En prueba` → `Terminado`
