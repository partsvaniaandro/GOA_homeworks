--1)
CREATE TABLE IF NOT EXISTS people (id INTEGER PRIMARY KEY, name TEXT NOT NULL, lastname TEXT NOT NULL, age INTEGER NOT NULL)
INSERT INTO people (name, lastname, age) VALUES
    ('Giorgi', 'Beridze', 14),
    ('Nino', 'Kapanadze', 10),
    ('Luka', 'Maisuradze', 19),
    ('Ana', 'Gelashvili', 9),
    ('Davit', 'Lomidze', 23),
    ('Mariam', 'Chkheidze', 20),
    ('Sandro', 'Tsiklauri', 17),
    ('Tamar', 'Khutsishvili', 18),
    ('Irakli', 'Japaridze', 16),
    ('Nika', 'Gogoladze', 21);

SELECT name, lastname, age,
    CASE
        WHEN age < 10 THEN 'child'
        WHEN age BETWEEN 10 AND 17 THEN 'teen'
        ELSE 'adult'
    END AS status
FROM people;

--2)
CREATE TABLE IF NOT EXISTS products (id INTEGER PRIMARY KEY, product TEXT NOT NULL, price INTEGER NOT NULL)

INSERT INTO products (product, price) VALUES
    ('Laptop', 1200),
    ('Smartphone', 800),
    ('Headphones', 150),
    ('Keyboard', 70),
    ('Mouse', 35),
    ('Monitor', 300),
    ('USB Cable', 10),
    ('Webcam', 90),
    ('Desk Lamp', 40),
    ('Backpack', 60);

UPDATE products SET price = price * 100;

SELECT product, LENGTH(product) as name_length FROM products;

--3, 4)
CREATE TABLE IF NOT EXISTS users (id INTEGER PRIMARY KEY, username TEXT NOT NULL, gmail TEXT NOT NULL);

INSERT INTO users (username, gmail) VALUES
    ('giorgi_b', 'giorgi.beridze@gmail.com'),
    ('nino_k', 'nino.kapanadze@gmail.com'),
    ('luka_m', 'luka.maisuradze@gmail.com'),
    ('ana_g', 'ana.gelashvili@gmail.com'),
    ('davit_l', 'davit.lomidze@gmail.com'),
    ('mariam_c', 'mariam.chkheidze@gmail.com'),
    ('sandro_t', 'sandro.tsiklauri@gmail.com'),
    ('tamar_k', 'tamar.khutsishvili@gmail.com'),
    ('irakli_j', 'irakli.japaridze@gmail.com'),
    ('nika_g', 'nika.gogoladze@gmail.com');

SELECT UPPER(SUBSTR(username, 1, 1)) || LOWER(SUBSTR(username, 2)) AS username, gmail FROM users;

--5)
CREATE TABLE IF NOT EXISTS employees (id INTEGER PRIMARY KEY, name TEXT NOT NULL, lastname TEXT NOT NULL, salary INTEGER);
INSERT INTO employees (name, lastname, salary) VALUES
    ('Giorgi', 'Beridze', 1500),
    ('Nino', 'Kapanadze', 4200),
    ('Luka', 'Maisuradze', 900),
    ('Ana', 'Gelashvili', 5100),
    ('Davit', 'Lomidze', 3900),
    ('Mariam', 'Chkheidze', 800),
    ('Sandro', 'Tsiklauri', 1100),
    ('Tamar', 'Khutsishvili', 5500),
    ('Irakli', 'Japaridze', 2600),
    ('Nika', 'Gogoladze', 1500);

SELECT name || ' ' || lastname AS employee, '$' || salary,
CASE
    WHEN salary < 1000 THEN 'Low Salary'
    WHEN salary BETWEEN 1000 AND 3000 THEN 'Medium Salary'
    WHEN salary > 3000 THEN 'High Salary'
END AS salary_type
FROM employees;
