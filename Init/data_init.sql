-- Kategorie i Menu
INSERT INTO Categories VALUES (1, 'Appetizers'), (2, 'Main Course'), (3, 'Desserts'), (4, 'Drinks');

INSERT INTO Menu VALUES 
(101, 'Steak Tartare', 1, 45.00),
(102, 'Grilled Salmon', 2, 65.00),
(103, 'Valentine Chocolate Heart', 3, 25.00),
(104, 'Red Wine Glass', 4, 18.00),
(105, 'Pasta Carbonara', 2, 38.00);

-- Klienci
INSERT INTO Customers VALUES 
(1, 'Jan', 'Kowalski', 'jan.k@email.com', '2025-10-12'),
(2, 'Anna', 'Nowak', 'anna.n@email.com', '2026-01-05'),
(3, 'Piotr', 'Zieliński', 'piotr.z@email.com', '2026-02-14');

-- Zamówienia (z datą 14.02.2026)
INSERT INTO Orders VALUES 
(501, 1, '2026-02-14 12:30:00', 88.00, 'Completed'),
(502, 2, '2026-02-14 18:00:00', 108.00, 'Completed'),
(503, 3, '2026-02-14 19:15:00', 43.00, 'In Progress'),
(504, 1, '2026-02-14 20:00:00', 120.00, 'Pending');

-- Detale zamówień
INSERT INTO OrderDetails VALUES 
(1, 501, 101, 1), (2, 501, 104, 1), 
(3, 502, 102, 1), (4, 502, 103, 1), (5, 502, 104, 1), 
(6, 503, 103, 1), (7, 503, 104, 1); 