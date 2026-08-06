USE freelancer_finance;

-- Create a view named paid_invoices that shows only paid invoices.

CREATE VIEW paid_invoices AS
SELECT * FROM invoices
WHERE payment_status="Paid";


-- Create a view named pending_invoices that shows all pending invoices.

CREATE VIEW pending_invoices AS
SELECT * FROM invoices
WHERE payment_status = "Pending";


-- Create a view named client_invoice_details that shows:
-- Client Name
-- Client Email
-- Invoice Number
-- Amount
-- Payment Status

CREATE VIEW client_invoice_details AS
SELECT client_name, client_email, invoice_number, amount, payment_status
FROM invoices i
JOIN clients c
ON i.client_id = c.client_id;


-- Create a view named client_revenue showing:
-- Client Name
-- Total Revenue

CREATE VIEW client_revenue AS
SELECT client_name, SUM(amount) AS total_revenue
FROM clients c
JOIN invoices i
ON c.client_id = i.client_id
GROUP BY client_name;


-- Create a view named invoice_item_details showing:
-- Invoice Number
-- Client Name
-- Item Description
-- Item Amount

CREATE VIEW invoice_item_details AS
SELECT invoice_number, i.amount, client_name, description
FROM invoices i
JOIN clients c
ON i.client_id = c.client_id
JOIN invoice_items ii
ON i.invoice_id = ii.invoice_id
GROUP BY invoice_number;


-- Using the client_revenue view, display the top 3 highest-paying clients.

SELECT client_name FROM client_revenue
ORDER BY total_revenue DESC
LIMIT 3;


-- Using the paid_invoices view, find all invoices whose amount is greater than ₹20,000.
SELECT invoice_number FROM paid_invoices
WHERE amount>20000;


-- Create a view named invoice_summary that shows:
-- Invoice Number
-- Client Name
-- Total Items
-- Total Amount
-- (Hint: COUNT, GROUP BY, JOIN)

CREATE VIEW invoice_summary AS
SELECT invoice_number, client_name, COUNT(item_id) AS total_items , i.amount
FROM invoices i
JOIN clients c
ON i.client_id = c.client_id
JOIN invoice_items ii
ON i.invoice_id = ii.invoice_id
GROUP BY invoice_number, client_name, amount;



-- Create a view named client_statistics showing:
-- Client Name
-- Number of Invoices
-- Total Revenue
-- Average Invoice Amount
-- (Hint: COUNT, SUM, AVG)

CREATE VIEW client_statistics AS
SELECT client_name, SUM(amount) AS total_revenue, COUNT(invoice_number), AVG(amount)
FROM clients c
JOIN invoices i
ON c.client_id = i.client_id
GROUP BY client_name;


-- Using the client_statistics view, display only those clients whose total revenue is above the average revenue of all clients.

SELECT client_name
FROM client_statistics
WHERE total_revenue > (
SELECT AVG(total_revenue) FROM client_statistics
);



