-- VIEW - Ranking popularności dań

CREATE VIEW v_DishPopularity AS
SELECT
	m.DishName,
	COUNT(od.DishID) AS TimesOrdered
FROM Menu as m
INNER JOIN OrderDetails AS od ON m.DishID = od.DishID
GROUP BY m.DishName
