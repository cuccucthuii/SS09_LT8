CREATE TABLE Customers (
                           customer_id SERIAL PRIMARY KEY,
                           name VARCHAR(255) NOT NULL,
                           total_spent NUMERIC(10,2) DEFAULT 0
);
CREATE TABLE Orders (
                        order_id SERIAL PRIMARY KEY,
                        customer_id INT REFERENCES Customers(customer_id),
                        total_amount NUMERIC(10,2)
);
INSERT INTO Customers (name, total_spent)
VALUES
    ('Nguyen Van A', 0),
    ('Tran Thi B', 0),
    ('Le Hoang Minh', 0),
    ('Pham Thu Ha', 0),
    ('Do Quang Huy', 0);
INSERT INTO Orders (customer_id, total_amount)
VALUES
    (1, 250.00),
    (2, 150.50),
    (1, 300.00),
    (3, 120.75),
    (2, 200.00);

create or replace procedure add_order_and_update_customer(
    p_customer_id INT,
    p_amount NUMERIC
)language plpgsql
as $$
   BEGIN
       IF NOT EXISTS(
           SELECT customer_id FROM Customers where customer_id = p_customer_id
       ) THEN
           RAISE EXCEPTION 'Customer with ID % does not exit!', p_customer_id;
       end if;

       insert into Orders(customer_id, total_amount) VALUES (p_customer_id,p_amount);
       update Customers
       set total_spent = total_spent + p_amount
       where customer_id = p_customer_id;
   end;
$$;

call add_order_and_update_customer(1,400.00);

select * from Customers;