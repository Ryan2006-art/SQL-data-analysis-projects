select *
from rental;

select *
from customer;

select *
from film;

select *
from inventory;

---- calculate the number of days each movie was rented

select film.film_id,title,
substring(rental_date,1,10)as date_rented,datediff(return_date,rental_date) as days_rented
from film 
join inventory as inv
on film.film_id = inv.film_id
join rental as ren
on inv.inventory_id = ren.inventory_id
join customer as cus
on ren.customer_id = cus.customer_id;




----- compare the rental duration with the films allowed rental duration

select film.film_id,title,
substring(rental_date,1,10)as date_rented,datediff(return_date,rental_date) as days_rented,film.rental_duration
from film 
join inventory as inv
on film.film_id = inv.film_id
join rental as ren
on inv.inventory_id = ren.inventory_id
join customer as cus
on ren.customer_id = cus.customer_id;


---- identify films returned after the allowed rental duration

with overdue_rentals as
(
select cus.first_name,film.film_id,title,
substring(rental_date,1,10)as date_rented,datediff(return_date,rental_date) as days_rented,film.rental_duration
from film 
join inventory as inv
on film.film_id = inv.film_id
join rental as ren
on inv.inventory_id = ren.inventory_id
join customer as cus
on ren.customer_id = cus.customer_id
 )
 select *
 from overdue_rentals
 where days_rented > rental_duration ;




