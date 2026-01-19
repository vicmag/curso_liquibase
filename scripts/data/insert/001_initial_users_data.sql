-- liquibase formatted sql
-- changeset instructor:demo:id:003-1
-- comment: Insertar datos iniciales de demostración

-- Insertar usuarios de prueba
INSERT INTO users (username, email, full_name) VALUES
('jperez', 'juan.perez@empresa.com', 'Juan Pérez'),
('mgarcia', 'maria.garcia@empresa.com', 'María García'),
('clopez', 'carlos.lopez@empresa.com', 'Carlos López'),
('admin', 'admin@empresa.com', 'Administrador del Sistema'),
('tester', 'tester@empresa.com', 'Usuario de Pruebas')
ON CONFLICT (username) DO NOTHING;

-- rollback DELETE FROM users WHERE username IN ('jperez', 'mgarcia', 'clopez', 'admin', 'tester');

-- changeset instructor:demo:id:003-2
-- comment: Insertar productos de demostración

INSERT INTO products (sku, name, description, price, category, stock_quantity) VALUES
('PROD-001', 'Laptop Dell XPS 13', 'Laptop ultradelgada 13 pulgadas, 16GB RAM, 512GB SSD', 1299.99, 'Electrónica', 10),
('PROD-002', 'Mouse Logitech MX Master 3', 'Mouse ergonómico avanzado para productividad', 99.99, 'Accesorios', 25),
('PROD-003', 'Teclado Mecánico RGB', 'Teclado gaming con switches blue y retroiluminación RGB', 79.99, 'Accesorios', 15),
('PROD-004', 'Monitor 4K 27"', 'Monitor UHD para diseño gráfico y desarrollo', 499.99, 'Electrónica', 8),
('PROD-005', 'Disco SSD 1TB NVMe', 'Disco de estado sólido de alta velocidad para PC', 89.99, 'Componentes', 30)
ON CONFLICT (sku) DO NOTHING;

-- rollback DELETE FROM products WHERE sku LIKE 'PROD-%';
