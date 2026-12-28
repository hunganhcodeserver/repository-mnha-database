-- EXERCISE: Write the following queries, based on the database schema

--- Product(maker,model, type)
--- PC(model, speed, ram, hd, price) 
--- Laptop(model, speed, ram, hd, screen, price) 
--- Printer(model, color, type, price)

--- a) Find the average speed of PC’s.

SELECT avg(speed) FROM PC;

--- b) Find the average speed of Laptops costing over $1000.

SELECT avg(speed) FROM Laptop WHERE price > 1000;

--- c) Find the average price of PC’s made by manufacturer “A.”

SELECT avg(PC.price) FROM PC, Product WHERE PC.model = Product.model AND Product.maker = 'A';

--- ! d) Find the average price of PC’s and Laptops made by manufacturer “D.” 

SELECT avg(PL.price) FROM
	(( SELECT PC.price 
	   FROM PC, Product 
	   WHERE PC.model = Product.model AND Product.maker = 'D'
	  )
	UNION
	 ( SELECT Laptop.price 
	   FROM Laptop, Product
	   WHERE Laptop.model = Product.model AND Product.maker = 'D')) 
AS PL;

--- e) Find, for each different speed, the average price of a PC.

SELECT speed, avg(price) FROM PC GROUP BY speed;

--- ! f) Find for each manufacturer, the average screen size of its Laptops.

SELECT Product.maker, avg(Laptop.screen) FROM Laptop, Product WHERE Product.model = Laptop.model
GROUP BY Product.maker;

--- ! g) Find the manufacturers that make at least three different models of PC. 

SELECT Product.maker FROM PC, Product WHERE PC.model = Product.model
GROUP BY maker HAVING count(maker) >= 3;

--- ! h) Find for each manufacturer who sells PC’s the maximum price of a PC.

SELECT Product.maker FROM PC,Product WHERE PC.model = Product.model 
AND PC.price >= ALL(SELECT PC.price FROM PC);

--- ! i) Find, for each speed of PC above 2.0, the average price.

SELECT speed, avg(PC.price:) FROM PC WHERE speed > 2.0 
GROUP BY speed;

--- !! j) Find the average hard disk size of a PC for all those manufacturers that make Printers.

SELECT avg(hd), Product.maker
FROM Product, (SELECT maker
			   FROM Product
			   WHERE Product.type = 'Printer'
			   GROUP BY maker)
as A, PC
WHERE Product.maker = A.maker
and Product.model = PC.model
GROUP BY Product.maker;