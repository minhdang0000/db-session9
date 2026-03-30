create view customersales as
select customer_id, sum(amount) as total_amount
from sales
group by customer_id;

select * from customersales where total_amount > 1000;

update customersales
set total_amount = 2000
where customer_id = 1;