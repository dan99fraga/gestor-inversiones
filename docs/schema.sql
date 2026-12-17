-- =============================================================================
-- Gestor de Inversiones - Esquema inicial de base de datos (v0.1 - MVP)
-- Motor objetivo: MySQL 8.x
-- Nota: Esquema inicial abierto a futuras modificaciones y migraciones
-- conforme evolucione el proyecto (v0.2, v1.0).
-- =============================================================================

CREATE DATABASE IF NOT EXISTS gestor_inversiones
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE gestor_inversiones;

CREATE TABLE brokers (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    base_currency CHAR(3) NOT NULL DEFAULT 'EUR',
    notes TEXT NULL,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT uk_brokers_name UNIQUE (name)
) ENGINE=InnoDB;

CREATE TABLE assets (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    ticker VARCHAR(20) NOT NULL,
    isin VARCHAR(12) NULL,
    name VARCHAR(120) NOT NULL,
    asset_type ENUM('STOCK', 'ETF', 'BOND', 'CASH', 'OTHER') NOT NULL,
    currency CHAR(3) NOT NULL DEFAULT 'EUR',
    active BOOLEAN NOT NULL DEFAULT TRUE,
    notes TEXT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT uk_assets_ticker_currency UNIQUE (ticker, currency),
    CONSTRAINT uk_assets_isin UNIQUE (isin)
) ENGINE=InnoDB;

CREATE TABLE transactions (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    broker_id BIGINT UNSIGNED NOT NULL,
    asset_id BIGINT UNSIGNED NOT NULL,
    transaction_type ENUM('BUY', 'SELL') NOT NULL,
    transaction_date DATETIME NOT NULL,
    quantity DECIMAL(18, 6) NOT NULL,
    unit_price DECIMAL(18, 6) NOT NULL,
    fee DECIMAL(18, 6) NOT NULL DEFAULT 0.000000,
    currency CHAR(3) NOT NULL,
    status ENUM('ACTIVE', 'CANCELLED') NOT NULL DEFAULT 'ACTIVE',
    notes TEXT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_transactions_broker
        FOREIGN KEY (broker_id) REFERENCES brokers(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_transactions_asset
        FOREIGN KEY (asset_id) REFERENCES assets(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT chk_transactions_quantity CHECK (quantity > 0),
    CONSTRAINT chk_transactions_unit_price CHECK (unit_price > 0),
    CONSTRAINT chk_transactions_fee CHECK (fee >= 0),
    INDEX idx_transactions_date (transaction_date),
    INDEX idx_transactions_broker_asset_date (broker_id, asset_id, transaction_date),
    INDEX idx_transactions_asset_date (asset_id, transaction_date)
) ENGINE=InnoDB;

CREATE TABLE watchlist_items (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    asset_id BIGINT UNSIGNED NOT NULL,
    target_buy_price DECIMAL(18, 6) NULL,
    priority ENUM('LOW', 'MEDIUM', 'HIGH') NOT NULL DEFAULT 'MEDIUM',
    thesis TEXT NULL,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT uk_watchlist_asset UNIQUE (asset_id),
    CONSTRAINT fk_watchlist_asset
        FOREIGN KEY (asset_id) REFERENCES assets(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT chk_watchlist_target_price
        CHECK (target_buy_price IS NULL OR target_buy_price > 0),
    INDEX idx_watchlist_active_priority (active, priority)
) ENGINE=InnoDB;
