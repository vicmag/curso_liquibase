-- liquibase formatted sql
-- changeset instructor:demo:id:002-1
-- comment: Crear tabla de productos para catálogo

CREATE TABLE IF NOT EXISTS products (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    sku VARCHAR(20) NOT NULL UNIQUE,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL CHECK (price > 0),
    stock_quantity INTEGER DEFAULT 0,
    category VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- rollback DROP TABLE IF EXISTS products;

-- changeset instructor:demo:id:002-2
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_products_category ON products(category);
CREATE INDEX idx_products_price ON products(price);

-- changeset instructor:demo:id:002-3
-- comment: Agregar columna de auditoría
ALTER TABLE products ADD COLUMN audit_user VARCHAR(50) DEFAULT 'system';
