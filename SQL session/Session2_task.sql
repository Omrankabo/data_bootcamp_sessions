
--From customer table need to replace palakol city to be Banha city
UPDATE CUSTOMER
SET CITY = 'Banha' 
WHERE CITY = 'palakol'

--From Supplier table need to update Id = 1 >> city to be banha >> country to be Egypt
SELECT * 
FROM Supplier
WHERE ID = 39 OR ID = 1

UPDATE Supplier
SET 
	CITY = 'Banha', 
	COUNTRY = 'Egypt'
WHERE ID = 1
--use supplier table to insert new row with the following
INSERT INTO Supplier values(39,'Silicon','Ahmed','Manager','Banha','Egypt',2325552,1,'ahmed@datageeks.com',Null,Null)
--how many customers have more than 20 orders?

SELECT cus.ID, cus.FIRSTNAME , count(ord.ID) AS ORDERS_AMOUNT
FROM CUSTOMER cus
LEFT JOIN 
	orders ord
	ON cus.ID = ord.CUSTOMERID
GROUP BY cus.ID, cus.FIRSTNAME
HAVING count(ord.ID) > 20
--need to know max_qunatity for each product, your query should have product name

SELECT PRO.PRODUCTNAME, MAX(ORT.QUANTITY) AS MAX_QNANTITY_PER_ORDER
FROM PRODUCT as PRO
LEFT JOIN 
	ORDERITEM AS ORT
	ON 
		PRO.ID = ORT.PRODUCTID
GROUP BY PRO.PRODUCTNAME