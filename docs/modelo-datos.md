# Modelo de Datos — Gestor de Inversiones (`v0.1 - MVP`)

> [!NOTE]
> **Documento vivo (abierto a modificaciones futuras):** Este modelo representa el diseño inicial para la `v0.1 - MVP`. Queda abierto a ajustes durante el desarrollo y a futuras ampliaciones conforme se incorporen las funcionalidades de `v0.2` y `v1.0`.

## 1. Esquema de la base de datos (MySQL Workbench y espacio visual)

- **Modelo editable en MySQL Workbench:** [`docs/Gestor.mwb`](Gestor.mwb)

*(Espacio reservado para incrustar además la imagen del esquema visual exportada en PNG desde MySQL Workbench — Archivo → Exportar → Exportar como PNG — si se desea previsualizar directamente aquí.)*

<!--
Cuando exportes la imagen del esquema visual, guárdala en `docs/img/esquema-bd.png` y descomenta la línea siguiente:
![Esquema visual de la base de datos](img/esquema-bd.png)
-->

---

## 2. Diagrama Entidad-Relación (versión inicial editable)

```mermaid
erDiagram
    brokers ||--o{ transactions : "registra"
    assets ||--o{ transactions : "participa en"
    assets ||--o| watchlist_items : "en seguimiento"

    brokers {
        BIGINT id PK
        VARCHAR name UK "Nombre único del bróker/cuenta"
        CHAR base_currency "ISO 4217 (EUR, USD...)"
        TEXT notes
        BOOLEAN active "Borrado lógico"
        TIMESTAMP created_at
        TIMESTAMP updated_at
    }

    assets {
        BIGINT id PK
        VARCHAR ticker "Ej: VWCE, AAPL, MSFT"
        VARCHAR isin UK "Opcional, 12 caracteres"
        VARCHAR name "Nombre completo"
        ENUM asset_type "STOCK, ETF, BOND, CASH, OTHER"
        CHAR currency "ISO 4217"
        BOOLEAN active "Borrado lógico"
        TEXT notes
        TIMESTAMP created_at
        TIMESTAMP updated_at
    }

    transactions {
        BIGINT id PK
        BIGINT broker_id FK
        BIGINT asset_id FK
        ENUM transaction_type "BUY, SELL"
        DATETIME transaction_date "Orden cronológico exacto"
        DECIMAL quantity "DECIMAL(18,6) > 0"
        DECIMAL unit_price "DECIMAL(18,6) > 0"
        DECIMAL fee "DECIMAL(18,6) >= 0 (default 0)"
        CHAR currency "ISO 4217"
        ENUM status "ACTIVE, CANCELLED"
        TEXT notes
        TIMESTAMP created_at
        TIMESTAMP updated_at
    }

    watchlist_items {
        BIGINT id PK
        BIGINT asset_id FK, UK "Referencia única al activo"
        DECIMAL target_buy_price "Precio objetivo opcional"
        ENUM priority "LOW, MEDIUM, HIGH"
        TEXT thesis "Motivo o tesis de seguimiento"
        BOOLEAN active "Permite archivar sin perder notas"
        TIMESTAMP created_at
        TIMESTAMP updated_at
    }
```

---

## 3. Descripción de tablas (`v0.1 - MVP`)

- **`brokers`**: Catálogo de brókers o cuentas donde se operan y custodian los activos. Usa borrado lógico (`active`) para no perder integridad histórica.
- **`assets`**: Catálogo maestro de activos financieros (acciones, ETF, bonos, efectivo u otros), compartido entre la cartera y la lista de seguimiento.
- **`transactions`**: Registro cronológico (*ledger*) de compras y ventas manuales con precisión decimal exacta (`DECIMAL(18,6)`).
- **`watchlist_items`**: Lista de seguimiento de activos (`FR14`), enlazada 1 a 0..1 con `assets` para evitar duplicidad de datos y conservar la tesis/precio objetivo aunque el activo pase después a cartera.

## 4. Decisiones clave de diseño

1. **Fuente única de verdad para el PMP:** No se almacenan columnas mutables de `pmp` o `cantidad_actual` en tablas de resumen en `v0.1`. Las posiciones y el Precio Medio Ponderado se calculan dinámicamente en Java desde `transactions` ordenadas por `transaction_date`, evitando descuadres y simplificando el recálculo futuro (`FR9`).
2. **Orden cronológico determinista:** Se utiliza `DATETIME` en `transaction_date` para ordenar correctamente varias operaciones realizadas en el mismo día.
3. **Preparado para evolucionar:** `transactions` ya incluye `fee` (por defecto `0`, para `#4`) y `status` (`ACTIVE`/`CANCELLED`, para `FR9`), y `watchlist_items` incluye `target_buy_price` (preparado para alertas futuras en `#11`).

## 5. Evolución prevista (abierta a cambios en `v0.2` y `v1.0`)

En próximas iteraciones, este modelo podrá modificarse o ampliarse con tablas adicionales como:
- `cash_movements` (efectivo multidivisa y separación de aportaciones/retiradas — `FR5`, `#8`).
- `dividends` (dividendos cobrados y previsión/calendario — `FR7`, `FR8`).
- `asset_valuations` (histórico de valoraciones actuales — `FR11`).
- `transaction_audit_log` (trazabilidad detallada de ediciones/anulaciones — `FR9`).

## 6. Archivos y scripts relacionados

- [`docs/Gestor.mwb`](Gestor.mwb) — Modelo relacional editable en MySQL Workbench.
- [`docs/schema.sql`](schema.sql) — Definición DDL inicial de tablas, restricciones e índices para MySQL 8.x.
- [`docs/seed.sql`](seed.sql) — Datos de prueba iniciales (incluye un ejemplo verificable de cálculo de PMP y un activo en seguimiento).
