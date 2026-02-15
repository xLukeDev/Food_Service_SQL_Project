-- Klient, ktory zaplacil najwiecej 14.02

SELECT TOP 1
	c.FirstName,
	c.LastName,
	SUM(o.TotalAmount) as TotalSpendMoney
FROM Customers AS c
INNER JOIN Orders AS o ON c.CustomerID = o.CustomerID
WHERE CAST(o.OrderDate AS Date) = '2026-02-14'
GROUP BY c.FirstName, c.LastName
ORDER BY TotalSpendMoney DESC;
