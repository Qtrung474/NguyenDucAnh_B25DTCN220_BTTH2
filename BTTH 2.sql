SELECT p.id, p.name, p.price, p.stock
FROM Products p
JOIN Categories c ON p.category_id = c.id
WHERE c.name = 'Nước giải khát'
  AND p.price BETWEEN 10000 AND 50000
  AND p.stock > 0;
  
SELECT *
FROM Customers
WHERE full_name LIKE 'Nguyễn %' OR address LIKE '%Hà Nội%';

SELECT o.id, o.order_date, o.status, c.full_name
FROM Orders o
JOIN Customers c ON o.customer_id = c.id
ORDER BY o.order_date DESC;

SELECT c.full_name, o.order_date, p.name, od.quantity, od.price
FROM Orders o
JOIN Customers c ON o.customer_id = c.id
JOIN OrderDetails od ON o.id = od.order_id
JOIN Products p ON od.product_id = p.id
WHERE o.id = 'NHAP_MA_DON_HANG';

SELECT c.*
FROM Customers c
LEFT JOIN Orders o ON c.id = o.customer_id
WHERE o.id IS NULL;