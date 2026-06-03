select * from customers
inner join orders
on orders.customer_id = customers.id
where sales > (select avg(sales) from  orders)