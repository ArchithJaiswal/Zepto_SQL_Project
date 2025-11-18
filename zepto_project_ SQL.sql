drop table if exists zepto;
create table zepto(
sku_id serial primary key,
category varchar(120),
name varchar(150) not null,
mrp numeric(8,2),
discountPercent numeric(5,2),
availablequantity INTEGER,
discountedsellingprice numeric(8,2),
weightingms integer,
outofstock boolean,
quantity integer
);


SELECT COUNT(*) FROM ZEPTO;

SELECT * FROM ZEPTO
LIMIT 10;

SELECT * FROM ZEPTO
WHERE NAME IS NULL
OR
mrp IS NULL
OR
discountpercent IS NULL
OR
availablequantity IS NULL
OR
discountedsellingprice IS NULL
OR
weightingms IS NULL
OR
outofstock IS NULL
OR
quantity IS NULL;

--different product categories
select distinct category
from zepto
order by category;

--products in stock vs out of stock
select outofstock,count(sku_id)
from zepto
group by outofstock;

--product names present multiple times
select name, count(sku_id) as "num of skus"
from zepto
group by name
having count(sku_id) > 1
order by count(sku_id) desc;

-- data cleaning

--product price with price zero
select * from zepto
where mrp = 0
order by name;

delete from zepto 
where mrp = 0;

--converting paise to rupees
update zepto
set mrp =mrp/100.0,
discountedsellingprice =discountedsellingprice/100.0;

-- top 10 best value products based on discount percentage
select distinct name,mrp, discountPercent
from zepto
order by discountpercent desc
limit 10;

-- products with high mrp but out of stock
select distinct name,mrp,outofstock
from zepto
where outofstock = true and mrp > 300
order by mrp
;

-- estimated revenue on each category
select distinct category,sum(discountedsellingprice * availablequantity)as total_revenue
from zepto
group by category;

-- all products where mrp is greater than 500 and discount is more than 10%
select distinct name,mrp,discountpercent
from zepto
where mrp > 500 and discountpercent > 10
order by mrp;

--top 5 categories offering highest discount percentage

select distinct category,round(avg(discountpercent),2) as avg_discount
from zepto
group by category 
order by avg_discount desc
limit 5;

--find price per gram for products above 100g and sort by best value

select distinct name,weightingms,discountedsellingprice,discountedsellingprice/weightingms as price_per_gram
from zepto
where weightingms >=100
ORDER BY PRICE_PER_GRAM DESC;

--group products into categories low,medium,bulk

select distinct name,weightingms,
case
when weightingms < 1000 then 'low'
when weightingms < 5000 then 'medium'
else 'bulk'
end as weight_category
from zepto;

-- total overall inventory weight

select category, sum(weightingms *availablequantity) as weight
from zepto
group by category
order by weight desc;