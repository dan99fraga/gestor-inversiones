# Gestor de Inversiones

Aplicación personal de escritorio para gestionar carteras de inversión, movimientos de capital y activos en seguimiento de forma unificada.  
El proyecto se encuentra en **fase de diseño técnico y preparación de la `v0.1 - MVP`**.

## Objetivo

Llevar un registro centralizado de inversiones y movimientos de capital procedentes de distintos brókers en una sola aplicación, permitiendo consultar tanto una **visión global consolidada** como el detalle de **cada cuenta de forma independiente**.

## Stack tecnológico (`v0.1 - MVP`)

- **Lenguaje:** Java 21 (LTS)
- **Interfaz de escritorio:** JavaFX 21 (FXML + CSS)
- **Base de datos:** MySQL 8.x (JDBC + patrón DAO)
- **Build y tests:** Maven · JUnit 5

## Alcance por versiones (Roadmap)

### `v0.1 - MVP` (Núcleo mínimo funcional)
- [x] Decisión de plataforma y stack tecnológico (`#22`).
- [x] Diseño inicial del modelo de datos relacional (`#37`).
- [ ] Diseño de pantallas principales (`#13`).
- [ ] Gestión de brókers/cuentas y activos (`FR1`).
- [ ] Registro manual de compras/ventas con precio manual (`FR2`, `FR3`).
- [ ] Cálculo automático del **Precio Medio Ponderado (PMP)** (`FR4`).
- [ ] Consulta y filtrado básico del histórico de operaciones (`FR13`).
- [ ] Lista de seguimiento de activos / *Watchlist* (`FR14`).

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

- [Especificación funcional](docs/especificacion-funcional.md): requisitos funcionales (`FR1`–`FR14`), requisitos no funcionales (`NFR`) y estado de decisiones.
- [Registro de decisiones (ADR)](docs/decisiones.md): decisiones técnicas y funcionales acordadas.
- [Modelo de datos](docs/modelo-datos.md): diagrama ER, explicación de tablas (abierto a futuras modificaciones) y espacio reservado para el esquema visual.
- [Esquema SQL (`docs/schema.sql`)](docs/schema.sql) y [datos de prueba (`docs/seed.sql`)](docs/seed.sql) para MySQL 8.x.
- [Issues del proyecto](https://github.com/dan99fraga/gestor-inversiones/issues): seguimiento detallado por etiquetas e hitos (*Milestones*).

## Seguimiento del trabajo

Las tareas y decisiones se organizan en **GitHub Issues** (agrupadas en Milestones) y en el tablero **Gestión de inversiones** de **GitHub Projects**, siguiendo el flujo:

`Ideas` → `Por definir` → `Priorizado` → `En curso` → `En prueba` → `Terminado`
