
SELECT *
FROM clients
WHERE EXTRACT(YEAR FROM AGE(CURRENT_DATE, birth_date))
BETWEEN 18 AND 30
AND address ILIKE '%Москва%';



INSERT INTO orders
    (client_id, order_date, assembly_term, additional_info, delivery_address)
VALUES
    (1, '2008-03-15', 5, 'Учебный заказ', 'Москва, ул. Ленина, 10'),
    (2, '2008-06-20', 7, 'Учебный заказ', 'Москва, ул. Мира, 15'),
    (3, '2008-11-10', 4, 'Учебный заказ', 'Санкт-Петербург, Невский пр., 20');




SELECT DISTINCT
    c.*
FROM clients c
INNER JOIN orders o
    ON c.client_id = o.client_id
WHERE EXTRACT(YEAR FROM o.order_date) = 2008;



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




SELECT *
FROM clients_2008;




INSERT INTO clients_2008
    (client_id, surname, first_name, patronymic, contact_phone)
VALUES
    (11, 'Орлова', 'Екатерина', 'Ивановна', NULL);



UPDATE clients_2008
SET contact_phone = '7' || SUBSTRING(contact_phone FROM 2)
WHERE contact_phone LIKE '8%';




SELECT surname, first_name, contact_phone
FROM clients_2008;




DELETE FROM clients_2008
WHERE surname ILIKE 'А%'
   OR surname ILIKE 'Б%'
   OR surname ILIKE 'В%';


SELECT *
FROM clients_2008;


.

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
