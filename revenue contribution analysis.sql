select *
from payment ;

select *
from category;

select *
from film_category;

select *
from film;

-- revenue per film category

select cat.category_id,cat.name,sum(rental_rate) as revenue
from category as cat 
join film_category as fil
on cat.category_id = fil.category_id
join
film 
on fil.film_id =film.film_id
group by category_id
order by category_id
;


----- rank categories by revenue

select rank() over (order by sum(rental_rate)  desc) as revenue_position
,cat.name,sum(rental_rate) as revenue,cat.category_id
from category as cat 
join film_category as fil
on cat.category_id = fil.category_id
join
film 
on fil.film_id =film.film_id
group by category_id
order by revenue desc
;


--- each categorys percentage contribution to the total revenue

with total_revenue as 
(
select rank() over (order by sum(rental_rate)  desc) as revenue_position,cat.name,sum(rental_rate) as revenue
from category as cat 
join film_category as fil
on cat.category_id = fil.category_id
join
film 
on fil.film_id =film.film_id
group by name
order by revenue desc)
select *,
round((revenue/(select sum(revenue) 
from total_revenue))*100,2)as pct_contribution
from total_revenue;


--- top 3 categories in terms of revenue

select rank() over (order by sum(rental_rate)  desc) as revenue_position
,cat.name,sum(rental_rate) as revenue,cat.category_id
from category as cat 
join film_category as fil
on cat.category_id = fil.category_id
join
film 
on fil.film_id =film.film_id
group by category_id
order by revenue desc
limit 3
;




