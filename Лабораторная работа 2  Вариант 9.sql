--Выбрать всех клиентов в возрасте от 18 до 30 лет, проживающих в Москве.
SELECT *
FROM clients
WHERE EXTRACT(YEAR FROM AGE(CURRENT_DATE, birth_date))
BETWEEN 18 AND 30
AND address ILIKE '%Москва%';


--Выбрать всех клиентов, сделавших заказы в 2008 году.
SELECT DISTINCT
c.*
FROM clients c
INNER JOIN orders o
ON c.client_id = o.client_id
WHERE EXTRACT(YEAR FROM o.order_date) = 2008;



--Создать таблицу, содержащую данные 2 запроса с указанием контактных телефонов.
SELECT DISTINCT
c.client_id,
c.surname,
c.first_name,
c.patronymic,
c.contact_phone
INTO clients_2008
FROM clients c
INNER JOIN orders o
ON c.client_id = o.client_id
WHERE o.order_date >= '2008-01-01'
AND o.order_date < '2009-01-01';



--Добавить в созданную таблицу клиентов, у которых отсутствует контактный телефон.
INSERT INTO clients_2008
(client_id, surname, first_name, patronymic, contact_phone)
SELECT
c.client_id,
c.surname,
c.first_name,
c.patronymic,
c.contact_phone
FROM clients c
WHERE c.contact_phone IS NULL
AND NOT EXISTS (
SELECT 1
FROM clients_2008 t
WHERE t.client_id = c.client_id
);


--В созданной таблице для всех клиентов, у которых номер телефона начинается на 8,
заменить первую цифру на 7.
UPDATE clients_2008
SET contact_phone = '7' || SUBSTRING(contact_phone FROM 2)
WHERE contact_phone LIKE '8%';



--Удалить из созданной таблицы всех клиентов с фамилиями на буквы «А», «Б» и «В».
DELETE FROM clients_2008
WHERE surname ILIKE 'А%'
OR surname ILIKE 'Б%'
OR surname ILIKE 'В%';



--Посчитать средний срок сборки заказов для каждого клиента.
SELECT
c.client_id,
c.surname,
c.first_name,
AVG(o.assembly_term) AS average_assembly_term
FROM clients c
INNER JOIN orders o
ON c.client_id = o.client_id
GROUP BY
c.client_id,
c.surname,
c.first_name
ORDER BY c.client_id;
