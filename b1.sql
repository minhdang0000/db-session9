select * from orders where customer_id = 2;

create index idx_customer_id on orders(customer_id);

select * from orders where customer_id = 2;