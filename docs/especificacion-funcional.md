# Especificación Funcional — Gestor de Inversiones

Documento vivo que centraliza los requisitos funcionales, requisitos no funcionales y decisiones del proyecto. Queda abierto a futuras modificaciones y ampliaciones conforme avance el desarrollo.

## 1. Requisitos funcionales (FR)

### Fase 1 — `v0.1 - MVP`
- **FR1 — Gestión de activos y brókers/cuentas:** Alta, consulta, edición y baja lógica de brókers/cuentas y activos financieros (acciones, ETF, bonos, efectivo y otros).
- **FR2 — Registro manual de operaciones:** Registro de compras y ventas manuales con fecha y hora, cuenta, activo y cantidad.
- **FR3 — Precio de compra manual:** Introducción manual del precio unitario de compra con precisión decimal exacta.
- **FR4 — Precio Medio Ponderado (PMP):** Cálculo automático del coste medio ponderado por activo para determinar el coste base y el resultado de las ventas.
- **FR13 — Listado y filtrado del histórico:** Consulta cronológica de operaciones con filtros por fecha, cuenta, activo y tipo.
- **FR14 — Lista de seguimiento de activos (Watchlist):** Gestión de activos en seguimiento con precio objetivo de compra opcional, prioridad y notas/tesis de inversión.

### Fase 2 — `v0.2 - Dividendos y Métricas`
- **FR5 — Efectivo multidivisa y multicuenta:** Control de liquidez por divisa y por bróker, con vista de efectivo global.
- **FR6 — Visión consolidada vs. por cuenta:** Consulta unificada de toda la cartera o filtrada por cuenta individual.
- **FR7 — Registro de dividendos:** Registro de dividendos cobrados detallando importe bruto, retenciones, gastos e importe neto.
- **FR8 — Dividendos futuros y calendario:** Previsión de dividendos con fecha ex-dividendo, fecha de pago, previsión mensual y total anual.
- **FR9 — Edición y anulación de operaciones:** Corrección o anulación de operaciones manteniendo la trazabilidad histórica.
- **FR10 — Análisis de cartera:** Rendimiento, evolución temporal, distribución por activos/cuentas y comparativa frente a objetivos.
- **FR11 — Valoración actual de activos:** Registro de valoración actual para calcular el valor de mercado y plusvalías/minusvalías latentes.

### Fase 3 — `v1.0 - Seguridad y Extras`
- **FR12 — Copia de seguridad y exportación:** Exportación e importación de copias de seguridad completas de los datos.

## 2. Requisitos no funcionales (NFR)

- **Portabilidad (`#22` — Cerrado):** Aplicación de escritorio en **Java 21 (LTS) + JavaFX 21 + MySQL 8.x** con arquitectura en capas desacoplada (ver [`decisiones.md`](decisiones.md)).
- **Seguridad (`#21`, `#23`):** Mecanismo de bloqueo/PIN de la aplicación y cifrado de copias de seguridad.
- **Trazabilidad e integridad (`#15`, `#18`):** Recálculo coherente ante ediciones/anulaciones y confirmación previa al restaurar backups.

## 3. Decisiones acordadas y pendientes

### Decisiones cerradas
- `#22` Plataforma y stack tecnológico de la v1 → Ver [`docs/decisiones.md`](decisiones.md) (ADR-001).
- `#37` Modelo de datos inicial (`v0.1 - MVP`) → Ver [`docs/modelo-datos.md`](modelo-datos.md) y [`docs/schema.sql`](schema.sql).

### Decisiones pendientes (`label:decision`)
- `#14` PMP y divisa en la vista consolidada (FR6)
- `#15` Alcance del recálculo en cascada al editar/anular (FR9)
- `#16` Valoración única por activo o por activo y cuenta (FR11)
- `#17` Formato del archivo de copia de seguridad (FR12)
- `#18` Confirmación antes de sobrescribir al restaurar backup (FR12)
- `#19` Método de cálculo del rendimiento (FR10)
- `#20` Objetivos por defecto de cartera eficiente (FR10)
- `#21` Mecanismo de bloqueo / PIN (NFR Seguridad)
- `#23` Cifrado del archivo de backup (NFR Seguridad)
