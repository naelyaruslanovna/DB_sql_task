-- Создание таблиц

-- 1. Создай базу shop, а в ней таблицу suppliers (поставщики):

-- supplier_id: первичный ключ, заполняется автоматически
-- name: до 100 символов, обязательное, уникальное
-- city: до 50 символов, обязательное
-- email: до 100 символов, уникальное, может быть пустым
-- created_at: дата, обязательное

CREATE TABLE suppliers(
    supplier_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    city VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    created_at DATE NOT NULL
);

-- 2. Создай таблицу products (товары):
-- product_id: первичный ключ, заполняется автоматически
-- title и category: обязательные
-- price: число с 2 знаками после запятой, обязательное, больше 0
-- quantity: целое, обязательное, по умолчанию 0, не меньше 0
-- is_available: булевое, обязательное, по умолчанию TRUE
-- delivery_date: дата, может быть пустой
-- supplier_id: внешний ключ на suppliers

CREATE TABLE products(
    product_id SERIAL PRIMARY KEY,
    title VARCHAR(70) NOT NULL,
    category VARCHAR(70) NOT NULL,
    price NUMERIC(10,2) NOT NULL CHECK (price > 0),
    quantity INTEGER NOT NULL DEFAULT 0 CHECK (quantity >= 0),
    is_available BOOLEAN NOT NULL DEFAULT TRUE,
    delivery_date DATE,
    supplier_id INTEGER REFERENCES suppliers(supplier_id)
);
INSERT INTO public.suppliers(name, city, email, created_at)
VALUES('ТехноМир','Бишкек', 'techno@gmail.com', '2022-03-15'),
('Ош Трейд','Ош', 'osh@gmail.com', '2023-07-01'),
('Альфа','Бишкек', NULL, '2024-01-20'),
('Сапат','Каракол', 'sapat@gmail.com', '2021-11-05');

INSERT INTO public.products(title,category,price,quantity,delivery_date,supplier_id)
VALUES('Ноутбук Lenovo','Электроника', 55000, 5, '2026-10-12', 1),
('Ноутбук Asus','Электроника', 62000, 3, NULL, 1),
('Наушники Sony','Электроника', 8500, 20, '2026-11-01', 3),
('Чайник','Кухня', 2500, 15, '2026-09-20', 2),
('Блендер','Кухня', 4800, 8, NULL, 2),
('Стол','Мебель', 12000, 4, '2026-12-05', 4),
('Стул','Мебель', 3500, 30, '2026-12-05', 4),
('Настольная лампа','Мебель', 1800, 12, '2026-08-14', 3);

-- TRUNCATE public.products, public.suppliers RESTART IDENTITY;
-- DROP TABLE products;
-- специальные ошибки для практики
INSERT INTO public.products(title,category,price,quantity,delivery_date,supplier_id)
VALUES('Ноутбук Lenovo','Электроника', -100, 5, '2026-10-12', 1);

INSERT INTO public.products(title,category,price,quantity,delivery_date,supplier_id)
VALUES
('Ноутбук Lenovo','Электроника', 55000, 5, '2026-10-12', 99);

INSERT INTO public.suppliers(name, city, email, created_at)
VALUES('Альфа','Токмок', NULL, '2024-01-09');

-- Выборка
-- 6. Псевдонимы и вычисления. 
-- Выведи название,
--  цену, 
--  общую стоимость остатка (total_cost) 
--  и цену со скидкой 10%, 
--  округлённую до целого (sale_price).

SELECT title, price, price * quantity AS total_cost,
ROUND(price * 0.9) AS sale_price
FROM public.products;

-- 7. Фильтрация:
-- а) электроника дороже 10000
-- б) товары с ценой от 2000 до 10000

SELECT * FROM public.products
WHERE price > 10000 AND category='Электроника';

SELECT * FROM public.products
WHERE price BETWEEN 2000 AND 10000;

-- 8. Списки и пустые значения:
-- а) поставщики из Бишкека и Каракола
-- б) товары без даты доставки
-- в) поставщики без email

SELECT * FROM public.suppliers
WHERE city IN ('Бишкек', 'Каракол');

SELECT * FROM public.products
WHERE delivery_date IS NULL;

SELECT * FROM public.suppliers
WHERE email IS NULL;

-- 9. Поиск по тексту:
-- а) товары, которые начинаются на «Ноутбук»
-- б) товары, в названии которых есть «стол» в любом регистре
-- в) то же самое через LIKE. Почему результат другой?
-- г) одним шаблоном с _ найди и «Стол», и «Стул»

SELECT * FROM public.products
WHERE title ILIKE 'Ноутбук%';

SELECT * FROM public.products
WHERE title ILIKE '%стол%';
SELECT * FROM public.products
WHERE title LIKE '%стол%';
-- ILIKE вернёт 2 строки: «Стол» и «Настольная лампа» (настольная).
--LIKE вернёт только лампу, потому что в ней «стол» с маленькой буквы, а в «Стол» буква С большая.
SELECT * FROM public.products
WHERE title LIKE 'Ст_л';

-- 10. Всё вместе. Выведи 3 самых дорогих товара 
-- из категорий «Кухня» и «Мебель», которых на складе больше 5 штук.
-- Покажи название, цену и стоимость остатка под именем total_cost.

SELECT title, price, quantity, price * quantity AS total_cost 
FROM public.products
WHERE category IN ('Кухня', 'Мебель') AND quantity > 5
ORDER BY price DESC LIMIT 3;



