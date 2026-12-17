# Registro de Decisiones (ADR) — Gestor de Inversiones

Este documento recoge las decisiones técnicas y funcionales acordadas a lo largo del proyecto. Es un documento vivo que podrá ampliarse o revisarse en futuras versiones.

---

## ADR-001: Plataforma y stack tecnológico de la `v0.1 - MVP`

- **Estado:** Aceptada
- **Fecha:** 2026-12-17
- **Issue relacionado:** `#22`

### Decisión
Construir la `v0.1 - MVP` como una **aplicación de escritorio en Java** con base de datos relacional local:

- **Lenguaje:** Java 21 (LTS)
- **Interfaz gráfica:** JavaFX 21 (FXML + CSS)
- **Base de datos:** MySQL 8.x mediante JDBC y patrón DAO (`PreparedStatement`)
- **Gestor de proyecto y dependencias:** Maven (`pom.xml`)
- **Testing:** JUnit 5 (tests unitarios para reglas de negocio y cálculo de PMP)
- **Precisión numérica financiera:** `java.math.BigDecimal` en Java y `DECIMAL(18, 6)` en MySQL (evitando `float`/`double`)

### Arquitectura en capas propuesta
Para mantener la lógica de negocio desacoplada de la interfaz gráfica y de la base de datos:

- `model` — Entidades de dominio y enumeraciones (`Broker`, `Asset`, `Transaction`, `WatchlistItem`, `PositionSummary`).
- `dao` — Acceso a datos en MySQL mediante JDBC.
- `service` — Lógica de negocio pura (`PmpCalculatorService`, `TransactionService`, `PortfolioService`, `WatchlistService`), testeable con JUnit sin levantar JavaFX ni MySQL.
- `ui` — Controladores JavaFX y vistas `.fxml`.

### Justificación y consecuencias
- **Alineación formativa:** Coincide directamente con el stack trabajado en DAM (Java 21 + SQL/MySQL).
- **Portabilidad futura:** Al aislar `model` y `service`, toda la lógica financiera puede reutilizarse si en el futuro se añade una API REST (Spring Boot) o una app móvil Android.
- **Compromiso:** La `v0.1` funcionará en escritorio con conexión a MySQL local; la sincronización en la nube o app móvil nativa queda para `v1.0` (`#12`).

---

## Próximas decisiones a documentar
Las decisiones abiertas en GitHub Issues con la etiqueta `decision` (`#14`–`#21`, `#23`) se irán añadiendo aquí como nuevos ADR conforme se cierren.
