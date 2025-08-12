-- 1. Retrieve all orders placed by a particular customer. (CustomerID = 104)
SELECT * FROM Orders
JOIN OrderHistory ON Orders.OrderID = OrderHistory.OrderID
WHERE OrderHistory.CustomerID = 104;
-- 2. Get details of all menu items for a specific restaurant. (RestaurantID = 301)
SELECT * FROM MenuItem 
WHERE RestaurantID = 301;
-- 3. List all items in a particular order. (OrderID = 502)
SELECT * FROM OrderSelection 
WHERE OrderID = 502;
-- 4. Find the total amount charged for a specific order. (OrderID = 500)
SELECT DeliveryFees+Taxes+Subtotal FROM Orders WHERE OrderID = 500;
-- 5. List all restaurants that offer a specific cuisine. (CuisineType = 'Mexican')
SELECT * FROM RESTAURANT
JOIN CuisineCategories ON CuisineCategories.RestaurantID = Restaurant.RestaurantID
WHERE CuisineCategories.Category = 'Mexican';
-- 6. Find all orders with a ”pending” delivery status. (None have Pending delivery status)
SELECT * FROM Orders 
WHERE DeliveryStatus = 'Pending';
-- 7. Retrieve the most recent order placed by a customer. (CustomerID = 102)
SELECT * FROM Orders 
WHERE CustomerID = 102 
ORDER BY CreatedAt DESC
LIMIT 1;
-- 8. List all completed orders within a specific date range. (Completed orders = 'Delivered' for DeliveryStatus. Date range = [2025/02/01, 2025/05/01))
SELECT * FROM Orders 
WHERE DeliveryStatus = 'Delivered' 
AND CreatedAt BETWEEN '2025-02-01' AND '2025-05-01';
-- 9. Find all available delivery personnel.
SELECT * FROM Driver 
WHERE Status = 'Available';
-- 10. List the most popular menu items across all restaurants.
SELECT 
	D.Name AS RestaurantName, 
	B.Name AS MenuItemName, 
	SUM(A.Quantity) AS QuantityOrdered 
FROM OrderSelection A
JOIN MenuItem B
	ON A.ItemID = B.ItemID
JOIN Restaurant C
	ON C.RestaurantID = B.RestaurantID
JOIN Profile D
	ON C.ProfileID = D.ProfileID
GROUP BY 
	D.Name, 
	B.Name
ORDER BY QuantityOrdered DESC