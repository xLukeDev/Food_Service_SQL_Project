-- CTE: Średnia wartość dzisiejszych zamówień (14.02)

WITH TodaySales AS(
	SELECT
		o.OrderID,
		o.TotalAmount
	FROM Orders AS o
	WHERE CAST(OrderDate AS DATE) = CAST(GETDATE() AS DATE)
)
SELECT
	COUNT(*) AS TotalOrders,
	SUM(ts.TotalAmount) AS Revenue,
	AVG(ts.TotalAmount) AS AvgOrderValue
FROM TodaySales AS ts