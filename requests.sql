-- 1. Все администраторы
select email, full_name
from users
where role='admin';

-- 2. Доступная электроника
select name, price
from products
where category='Electronics' 
	and price<50
order by price asc;

-- 3. Самые новые аккаунты
select email, created_at
from users
order by created_at desc
limit 10;

-- 4. Только клавиатуры
select name, category, price
from products
where name like '%Keyboard%'
order by name asc;

-- 5. Имена начинающиеся с А
select full_name, email
from users
where full_name like 'A%';

-- 6. Самая дешёвая мебель
select name, price
from products
where category = 'Furniture'
order by price asc
LIMIT 5;

-- 7. Средний ценовой диапазон
select name, category, price
from products
where PRICE between 100 and 200
order by PRICE desc
limit 10;

-- 8. Вторая страница дорогих товаров
select NAME, PRICE
from products
order by PRICE desc 
limit 5 offset 5;