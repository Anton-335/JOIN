CREATE TABLE IF NOT EXISTS CUSTOMERS (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    surname VARCHAR(100) NOT NULL,
    age INTEGER,
    phone_number VARCHAR(20)
);


CREATE TABLE IF NOT EXISTS ORDERS (
    id SERIAL PRIMARY KEY,
    date DATE NOT NULL,
    customer_id INTEGER NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    amount INTEGER,
    CONSTRAINT fk_customer
        FOREIGN KEY (customer_id)
        REFERENCES CUSTOMERS (id)
        ON DELETE CASCADE
);

INSERT INTO CUSTOMERS (name, surname, age, phone_number) VALUES ('Alexey', 'Ivanov', 30, '+79990000000');
        INSERT INTO CUSTOMERS (name, surname, age, phone_number) VALUES ('Maria', 'Petrova', 25, '+79991111111');
        
        INSERT INTO ORDERS (date, customer_id, product_name, amount) VALUES ('2023-10-01', 1, 'Laptop', 1);
        INSERT INTO ORDERS (date, customer_id, product_name, amount) VALUES ('2023-10-02', 1, 'Mouse', 2);
        INSERT INTO ORDERS (date, customer_id, product_name, amount) VALUES ('2023-10-03', 2, 'Keyboard', 1);
        
        SELECT o.product_name
FROM ORDERS o
JOIN CUSTOMERS c ON o.customer_id = c.id
WHERE LOWER(c.name) = 'alexey';
