select *
from rental;

select *
from customer;

select *
from payment;

----- total spent per customer;

select cus.customer_id,concat(first_name,' ',last_name)as full_name,sum(amount) as total_amount
from customer as cus
join payment as pay 
on cus.customer_id = pay.customer_id
group by customer_id
order by customer_id;

----- calculate eachh customers average payment

select cus.customer_id,concat(first_name,' ',last_name)as full_name,round(avg(amount),2)as avg_pay
from customer as cus
join payment as pay 
on cus.customer_id = pay.customer_id
group by customer_id
order by customer_id;
;



----- comparing each payment to the avg amount spent 

select cus.customer_id,concat(first_name,' ',last_name)as full_name,sum(amount)total_amount_paid,
 round( (select avg(amount)
  from payment),2)as avg_amount
from customer as cus
join payment as pay 
on cus.customer_id = pay.customer_id
group by customer_id
order by customer_id;



--- ranking customers according to the total spending

select rank() over(order by sum(amount) desc) ranking,concat(first_name,' ',last_name)as full_name,sum(amount)as total_spent
from customer as cus
join payment as pay 
on cus.customer_id = pay.customer_id
group by full_name
order by total_spent desc;


----- compare each customer payment with their previous payment

select cus.customer_id,concat(first_name,' ',last_name)as full_name,amount,
lag(amount) over (partition by customer_id order by customer_id)as previous_pay
from customer as cus
join payment as pay 
on cus.customer_id = pay.customer_id
order by customer_id;

---- categorise customer as high medium or low spenders

with category as
(
select concat(first_name,' ',last_name)as full_name,sum(amount)as total_spent
from customer as cus
join payment as pay 
on cus.customer_id = pay.customer_id
group by full_name
order by total_spent desc)
select*,
case 
		when total_spent < '100' then 'low '
        when total_spent > '150' then 'high '
        else 'medium'
	end as spender_type
from category;
