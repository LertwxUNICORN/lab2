--Выбрать клиентов в возрасте от 18 до 30 лет,проживающих в Москве.
SELECT *
FROM clients
WHERE EXTRACT(YEAR FROM AGE(CURRENT_DATE, birth_date))
BETWEEN 18 AND 30
AND address ILIKE '%Москва%';


--Выбрать клиентов, сделавших заказы в 2008 году.
SELECT DISTINCT
c.*
FROM clients c
INNER JOIN orders o
ON c.client_id = o.client_id
WHERE EXTRACT(YEAR FROM o.order_date) = 2008;



--Создать таблицу с данными клиентов из второго запроса, включая контактные телефоны.
CREATE TABLE clients_2008 AS
SELECT DISTINCT
c.client_id,
c.surname,
c.first_name,
c.patronymic,
c.contact_phone
FROM clients c
INNER JOIN orders o
ON c.client_id = o.client_id
WHERE EXTRACT(YEAR FROM o.order_date) = 2008;



-Добавить клиента без контактного телефона.
INSERT INTO clients_2008
(client_id, surname, first_name, patronymic, contact_phone)
VALUES
(11, 'Орлова', 'Екатерина', 'Ивановна', NULL);


--Заменить первую цифру 8 на 7 в номерах телефонов.
UPDATE clients_2008
SET contact_phone = '7' || SUBSTRING(contact_phone FROM 2)
WHERE contact_phone LIKE '8%';



--Удалить клиентов, фамилии которых начинаются на буквы А, Б и В.
DELETE FROM clients_2008
WHERE surname ILIKE 'А%'
OR surname ILIKE 'Б%'
OR surname ILIKE 'В%';



--Рассчитать средний срок сборки заказов для каждого клиента.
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
