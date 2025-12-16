-- Check if the total price is negetive.
select orders.o_totalprice
from mypractice.MY_NEW_SCHEMA.src_orders as orders
where orders.o_totalprice < 0