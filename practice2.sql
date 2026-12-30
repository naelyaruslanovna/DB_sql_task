-- 1. Один столбец. У Блендера появилась дата доставки: 2027-01-15. Запиши её.
SELECT * FROM public.products;

UPDATE public.products
SET delivery_date='2027-01-15'
WHERE title='Блендер';

SELECT * FROM public.suppliers;

-- 2. Несколько столбцов. 
-- Поставщик «Альфа» переехал в Токмок и завёл почту alfa@gmail.com.
--  Измени всё одним запросом.
UPDATE public.suppliers
SET city='Токмок',
email='alfa@gmail.com'
WHERE supplier_id=3;

-- 3. Изменение с вычислением:

-- а) подними цены на 10% только в категории «Кухня»
-- б) на склад привезли по 2 штуки каждого товара, увеличь quantity у все
UPDATE public.products
SET price = price * 1.1
WHERE category='Кухня';

UPDATE public.products
SET quantity = quantity + 2;

-- а) сделай недоступной (is_available) мебель дешевле 3000
UPDATE public.products
SET is_available=FALSE
WHERE category = 'Мебель' AND price < 3000;


-- б) одним запросом через IN поставь Столу и Стулу дату доставки 2027-02-01
UPDATE public.products
SET delivery_date='2027-02-01'
WHERE product_id IN (6,7);

-- Удаление:
-- а) удали недоступные товары
DELETE FROM public.products WHERE is_available=FALSE;

-- б) попробуй удалить поставщика «ТехноМир». Прочитай ошибку: какое ограничение сработало и почему?
DELETE FROM public.suppliers WHERE name='ТехноМир';
-- в) удали «ТехноМир» так, чтобы всё получилось. Подумай, что нужно удалить сначала
DELETE FROM public.products WHERE supplier_id=1;
DELETE FROM public.suppliers WHERE name='ТехноМир';


INSERT INTO public.products(title, category, price, quantity, delivery_date, supplier_id)
VALUES('Чайник', 'Кухня', 2750, 17, '2026-09-20', 2);

UPDATE public.products
SET price = 5280
WHERE title = 'Блендер';
UPDATE public.products 
SET price = 2750 
WHERE title = 'Чайник';