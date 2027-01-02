-- 1. Общая статистика. Одним запросом выведи количество товаров,
-- среднюю цену (2 знака после запятой), 
-- минимальную и максимальную цену. Дай колонкам понятные имена.

SELECT
COUNT(*) AS products_count,
ROUND(AVG(price),2) AS price_avg,
MAX(price) AS price_max,
MIN(price) AS price_min
FROM public.products;

-- 2. COUNT и пустые значения.
-- Выведи рядом COUNT(*) и COUNT(delivery_date).
-- Объясни в комментарии, почему числа разные.
-- Так как не считает пустые значения, 
-- во 2 случае счет только по заполненным, 
-- а в первом вывод количества всего
SELECT
COUNT(*) AS total_count,
COUNT(delivery_date) AS delivery_date_c
FROM public.products;

-- 3. Группировка.
-- Для каждой категории выведи количество товаров и среднюю цену (2 знака).
-- Отсортируй от самой дорогой категории к самой дешёвой.

SELECT * FROM public.products;

SELECT category, 
COUNT(*) AS product_count,
ROUND(AVG(price),2) AS price_avg
FROM public.products
GROUP BY category
ORDER BY price_avg DESC;

-- 4.Вычисление внутри агрегата.
-- Для каждой категории посчитай общую стоимость остатка (total_cost).
-- Выведи 2 категории с самой большой суммой.
SELECT category,
SUM(price * quantity) AS total_cost
FROM public.products
GROUP BY category
ORDER BY total_cost DESC LIMIT 2;

-- 5. Фильтр и группировка. Возьми только товары с ценой от 3000
-- включительно. 
-- Для каждого supplier_id выведи количество таких товаров 
-- и сколько всего штук на складе.
-- Порядок команд: SELECT → FROM → WHERE → GROUP BY → ORDER BY → LIMIT.

SELECT supplier_id,
COUNT(*) AS product_count,
SUM(quantity) AS total_quantity
FROM public.products
WHERE price >= 3000
GROUP BY supplier_id
ORDER BY supplier_id;
