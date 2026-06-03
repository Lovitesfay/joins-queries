/*
1. List the product id, product name, unit price and category name of all products.
Order by category name and within that, by product name.
*/

select 
	ProductID,
    ProductName,
    UnitPrice, 
    CategoryID
from 
	products
order by CategoryID and ProductName;   

/*
2. List the product id, product name, unit price and supplier name of all products
that cost more than $75. Order by product name.
*/

select 
	ProductID,
    ProductName,
    UnitPrice,
    SupplierID
 from 
	products
where 
	UnitPrice > 75
order by 
	ProductName;

/*
3. List the product id, product name, unit price, category name, and supplier name
of every product. Order by product name.
*/

select 
	ProductID,
    ProductName,
    UnitPrice,
    CategoryID,
    SupplierID
from 
	products
order by 
	ProductName;    
    
/* 
4. What is the product name(s) and categories of the most expensive products?
HINT: Find the max price in a subquery and then use that in your more complex
query that joins products with categories.
*/

select 
	ProductName, 
    categories.CategoryID,
    UnitPrice
from 
	products
join 
	categories on products.CategoryID = categories.CategoryID     
where UnitPrice = (
		select 
			max(UnitPrice)
		from 	
			products
		
);
		
 


/* 
5. List the order id, ship name, ship address, and shipping company name of every
order that shipped to Germany.
*/

select 
	OrderID,
    ShipName,
    ShipAddress,
    Companyname
from 
	Orders
join 
	shippers on orders.ShipVia = shippers.ShipperID
where
	ShipCountry = 'Germany';
    
/* 
6. List the order id, order date, ship name, ship address of all orders that ordered
"Sasquatch Ale"?
*/

select 
	OrderID,
    OrderDate,
    ShipName,
    ShipAddress
 from 
	orders
join 
	`order details` on orders.OrderID = `order details`.OrderID
join 
	products on `order details`.ProductID = products.ProductID
where 
	Productname = 'Sasquatch Ale';
