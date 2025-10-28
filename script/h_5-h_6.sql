-- ===================================================================
-- H-5: DISEÑO Y CREACIÓN DE LA BASE DE DATOS
-- ===================================================================

-- Tabla de Países
CREATE TABLE countries (
    id_country SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

-- Tabla de Roles de Usuario
CREATE TABLE roles (
    id_role SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);

-- Tabla de Impuestos
CREATE TABLE taxes (
    id_tax SERIAL PRIMARY KEY,
    percentage INTEGER NOT NULL
);

-- Tabla de Descuentos
CREATE TABLE discounts (
    id_discount SERIAL PRIMARY KEY,
    status varchar(50) DEFAULT 'active',
    percentage DECIMAL(5, 2) NOT NULL
);

-- Tabla de Ofertas
CREATE TABLE offers (
    id_offer SERIAL PRIMARY KEY,
    status varchar(50) DEFAULT 'active'
);

-- Tabla de Métodos de Pago
CREATE TABLE payments (
    id_payment SERIAL PRIMARY KEY,
    type VARCHAR(50) NOT NULL UNIQUE
);

-- Tabla de Estados de Factura
CREATE TABLE invoice_status (
    id_invoice_status SERIAL PRIMARY KEY,
    status VARCHAR(50) NOT NULL UNIQUE
);


-- ========= TABLAS DEPENDIENTES =========

-- Tabla de Clientes
CREATE TABLE customers (
    email VARCHAR(100) PRIMARY KEY,
    id_country INTEGER NOT NULL,
    id_role INTEGER NOT NULL,
    name VARCHAR(100) NOT NULL,
    age INTEGER,
    password VARCHAR(100) NOT NULL,
    physical_address TEXT,
    FOREIGN KEY (id_country) REFERENCES countries(id_country),
    FOREIGN KEY (id_role) REFERENCES roles(id_role)
);

-- Tabla de Productos
CREATE TABLE products (
    id_product SERIAL PRIMARY KEY,
    id_discount INTEGER,
    id_offer INTEGER,
    id_tax INTEGER NOT NULL,
    name VARCHAR(100) NOT NULL,
    details TEXT,
    minimum_stock INTEGER NOT NULL DEFAULT 0,
    current_stock INTEGER NOT NULL DEFAULT 0,
    price DECIMAL(10, 2) NOT NULL,
    price_with_tax DECIMAL(10, 2),
    FOREIGN KEY (id_discount) REFERENCES discounts(id_discount),
    FOREIGN KEY (id_offer) REFERENCES offers(id_offer),
    FOREIGN KEY (id_tax) REFERENCES taxes(id_tax)
);

-- Tabla de Facturas
CREATE TABLE invoices (
    id_invoice SERIAL PRIMARY KEY,
    customer_email VARCHAR(100) NOT NULL,
    id_payment INTEGER NOT NULL,
    id_invoice_status INTEGER NOT NULL,
    date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_to_pay DECIMAL(12, 2) NOT NULL,
    FOREIGN KEY (customer_email) REFERENCES customers(email),
    FOREIGN KEY (id_payment) REFERENCES payments(id_payment),
    FOREIGN KEY (id_invoice_status) REFERENCES invoice_status(id_invoice_status)
);

-- Tabla de Órdenes (Detalle de la Factura)
CREATE TABLE orders (
    id_order SERIAL PRIMARY KEY,
    id_invoice INTEGER NOT NULL,
    id_product INTEGER NOT NULL,
    detail TEXT,
    amount INTEGER NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (id_invoice) REFERENCES invoices(id_invoice),
    FOREIGN KEY (id_product) REFERENCES products(id_product)
);


-- ========= TABLAS PIVOTE (RELACIONES MUCHOS A MUCHOS) =========

CREATE TABLE products_customers (
    id_product INTEGER NOT NULL,
    customer_email VARCHAR(100) NOT NULL,
    PRIMARY KEY (id_product, customer_email),
    FOREIGN KEY (id_product) REFERENCES products(id_product),
    FOREIGN KEY (customer_email) REFERENCES customers(email)
);

--hack 5 fin --

-- ===================================================================
-- H-6: Script SQL para Operaciones CRUD
-- ===================================================================

-- Inserción de Registros (INSERT)

-- countries
INSERT INTO countries (name) VALUES
('Venezuela'),
('Colombia'),
('España');

select * from countries;

-- roles
INSERT INTO roles (name) VALUES
('Administrador'),
('Cliente V.I.P'),
('Cliente Premium');
select * from roles;

-- taxes (Impuestos del 5%, 10%, y 15%)
INSERT INTO taxes (percentage) VALUES
(5),
(10),
(15);
select * from taxes;

-- discounts (Descuentos del 5%, 10%, y uno inactivo del 15%)
INSERT INTO discounts (status, percentage) VALUES
('active', 5.00),
('active', 10.00),
('inactive', 15.00);
select * from discounts;

-- offers (Ofertas)
INSERT INTO offers (status) VALUES
('active'),
('active'),
('inactive');
select * from offers;

-- payments (Métodos de Pago)
INSERT INTO payments (type) VALUES
('Tarjeta de Crédito'),
('Transferencia Bancaria'),
('PayPal'),
('Efectivo'),
('Criptomonedas'),
('Débito Directo'),
('Pago Móvil');
select * from payments;

-- invoice_status (Estados de Factura)
INSERT INTO invoice_status (status) VALUES
('Pendiente de Pago'),
('Pagada'),
('Cancelada');
select * from invoice_status;


--- INSERTS A TABLAS DEPENDIENTES (Clientes y Productos) ---

-- customers (Asignando roles y países)
INSERT INTO customers (email, id_country, id_role, name, age, password, physical_address) VALUES
('sk.jin@email.com', 1, 1, 'Kim Seokjin', 33, 'bngtn123', 'Bello Monte Calle x, Caracas'), 
('agstd.suga@email.com', 2, 2, 'Min Yoongi', 32, 'bngtn456', 'av 25 Calle Z, Medellin'),
('j.hope@email.com', 3, 3, 'Jung Hoseok', 31, 'bngtn789', 'urb. XyZ calle 55, Barcelona');
select * from customers;

-- products (Relacionados con Descuentos, Ofertas e Impuestos)
INSERT INTO products (id_discount, id_offer, id_tax, name, details, minimum_stock, current_stock, price, price_with_tax) VALUES
(1, 1, 1, 'Refrigerador No-Frost Samsung 22 pies', 'Modelo Inverter, color acero inoxidable, dispensador de agua y hielo, panel digital', 10, 25, 850.00, 892.50), -- Tax 5%
(2, 2, 2, 'Lavadora Carga Frontal LG', 'Capacidad 20kg, tecnología TurboWash 360, motor Inverter Direct Drive, conectividad Wi-Fi', 12, 30, 900.00, 990.00),   -- Tax 10%
(NULL, NULL, 3, 'Freidora de Aire Hyundai XXL', 'Capacidad 7.3L, tecnología Twin TurboStar para eliminar grasa, panel digital, 5 programas', 40, 90, 250.00, 287.50);    -- Tax 15%
select * from products;

--- INSERTS A TABLA PIVOTE (products_customers) ---

-- El cliente 'sk.jin@email.com' está interesado en el Refrigerador (id 1)
INSERT INTO products_customers (id_product, customer_email) VALUES
(1, 'sk.jin@email.com');
select * from products_customers;

-- El cliente 'agstd.suga@email.com' está interesado en la Lavadora (id 2)
INSERT INTO products_customers (id_product, customer_email) VALUES
(2, 'agstd.suga@email.com');
select * from products_customers;

-- El cliente 'j.hope@email.com' está interesado en la Freidora de Aire (id 3)
INSERT INTO products_customers (id_product, customer_email) VALUES
(3, 'j.hope@email.com');
select * from products_customers;



--- CREACIÓN DE 3 FACTURAS (invoices) y SUS DETALLES (orders) ---

-- Factura 1 (Seokjin - Pagada)
INSERT INTO invoices (customer_email, id_payment, id_invoice_status, total_to_pay) VALUES
('sk.jin@email.com', 1, 2, 892.50); -- Total: 1x Refrigerador (892.50)
select * from invoices;

-- Detalle Factura 1
INSERT INTO orders (id_invoice, id_product, detail, amount, price) VALUES
(1, 1, 'Refrigerador con 5% de tax aplicado.', 1, 892.50);
select * from orders;

-- Factura 2 (yoongi - Pendiente de Pago)
INSERT INTO invoices (customer_email, id_payment, id_invoice_status, total_to_pay) VALUES
('agstd.suga@email.com', 3, 1, 990.00); -- Total: 1x Lavadora (990.00)
select * from invoices;

-- Detalle Factura 2
INSERT INTO orders (id_invoice, id_product, detail, amount, price) VALUES
(2, 2, 'Lavadora con 10% de tax aplicado.', 1, 990.00); 
select * from orders;

-- Factura 3 (Hoseok - Pagada)
INSERT INTO invoices (customer_email, id_payment, id_invoice_status, total_to_pay) VALUES
('j.hope@email.com', 6, 2, 575.00); -- Total: 2x Freidoras de aire (2*287.50)
select * from invoices;

-- Detalle Factura 3
INSERT INTO orders (id_invoice, id_product, detail, amount, price) VALUES
(3, 3, 'Freidora de aire con 15% de tax aplicado', 2, 287.50);
select * from orders;

-- Eliminación de Registros (DELETE)

-- 1- Borrar el primer usuario insertado (Kim Seokjin)

-- Borrar órdenes asociadas a la factura 1
DELETE FROM orders WHERE id_invoice = 1;
select * from orders;

-- Borrar factura del cliente
DELETE FROM invoices WHERE customer_email = 'sk.jin.email.com';
SELECT * FROM invoices;

-- Borrar productos_customers del cliente (si existen)
DELETE FROM products_customers WHERE customer_email = 'sk.jin.email.com';
SELECT * FROM products_customers;

-- Finalmente, borrar el cliente ('skjin.email.com')
DELETE FROM customers WHERE email = 'sk.jin.email.com';
SELECT * FROM customers;

SELECT '*** DELETE DEL PRIMER CLIENTE COMPLETADO ***' AS status;

-- Actualización de Registros (UPDATE)

-- Actualizar el último usuario insertado (Jung Hoseok)
select * from customers;
UPDATE customers
SET
    id_role = (SELECT id_role FROM roles WHERE name = 'Cliente V.I.P'),
    physical_address = 'Nueva Dirección: Calle 55, Barcelona, España',
    age = 31
WHERE
    email = 'j.hope@email.com';
SELECT * FROM customers;

-- Actualizar todos los impuestos: aumentar cada porcentaje en un 1%.
SELECT * FROM taxes;
UPDATE taxes
SET
    percentage = percentage + 1;
SELECT * FROM taxes;

-- Actualizar todos los precios de productos: Aumentar el precio base en un 2% y recalcular el precio con impuesto.
SELECT * FROM products;
UPDATE products AS p
SET
    price = p.price * 1.02, -- Aumento del 2%
    price_with_tax = ROUND(p.price * 1.02 * (1 + (t.percentage / 100.0)), 2)
FROM taxes AS t
WHERE p.id_tax = t.id_tax;
SELECT * FROM products;

SELECT '*** UPDATES COMPLETADOS ***' AS status;

-- LEER de Registros (READ)

-- Ver los clientes restantes con su nuevo rol y datos
SELECT *
FROM customers c
JOIN roles r ON c.id_role = r.id_role;

-- Ver los impuestos actualizados
SELECT * FROM taxes;

-- Ver los productos con los precios actualizados y su impuesto
SELECT p.name, p.price AS new_price, t.percentage AS tax_percentage, p.price_with_tax AS new_price_with_tax
FROM products p
JOIN taxes t ON p.id_tax = t.id_tax;

SELECT '*** TODAS LAS OPERACIONES CRUD COMPLETADAS CON ÉXITO ***' AS status;