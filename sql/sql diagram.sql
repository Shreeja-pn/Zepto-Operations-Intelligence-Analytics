USE Zepto_Operations;
GO

ALTER TABLE orders
ADD CONSTRAINT fk_orders_customers
FOREIGN KEY(customer_id)
REFERENCES customers(customer_id);


ALTER TABLE transactions
ADD CONSTRAINT fk_transactions_orders
FOREIGN KEY(order_id)
REFERENCES orders(order_id);


ALTER TABLE transactions
ADD CONSTRAINT fk_transactions_products
FOREIGN KEY(product_id)
REFERENCES products(product_id);


ALTER TABLE delivery
ADD CONSTRAINT fk_delivery_orders
FOREIGN KEY(order_id)
REFERENCES orders(order_id);


ALTER TABLE ratings
ADD CONSTRAINT fk_ratings_orders
FOREIGN KEY(order_id)
REFERENCES orders(order_id);