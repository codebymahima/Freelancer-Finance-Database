USE freelancer_finance;

-- =====================================================
-- SECTION 1 : APPLICATION QUERIES
-- =====================================================

-- Show all invoices:

SELECT * FROM invoices; 

-- Show all clients

SELECT * FROM clients; 

-- Show all paid invoices

SELECT * FROM invoices
WHERE payment_status = "Paid";

-- Show all unpaid invoices

SELECT * FROM invoices
WHERE payment_status = "Pending";

-- Show invoices above 20,000

SELECT * FROM invoices
WHERE amount > 20000;

-- Latest invoices

SELECT * FROM invoices
ORDER BY created_at DESC;

-- Oldest invoices

SELECT * FROM invoices
ORDER BY created_at ASC;

-- Top 5 highest amount invoices

SELECT * FROM invoices
ORDER BY amount DESC
LIMIT 5;

-- Get invoice number, amount and client name

SELECT invoice_number,
	client_name,
    amount FROM invoices i
    JOIN clients c
    ON i.client_id = c.client_id;

-- Client Name, Client Email, Invoice Number, Payment Status 

SELECT client_name, client_email, invoice_number, payment_status
FROM invoices i
JOIN clients c
ON i.client_id = c.client_id;

-- All the clients with or without invoice number

SELECT client_name, invoice_number
FROM clients c
LEFT JOIN invoices i
ON c.client_id = i.client_id;

-- Show client names with their respective invoice number and invoice item description 

SELECT invoice_number, client_name, description
FROM invoices i
JOIN clients c
ON i.client_id = c.client_id
JOIN invoice_items ii
ON i.invoice_id = ii.invoice_id;



-- =====================================================
-- SECTION 2 : BUSINESS ANALYTICS & REPORTING
-- =====================================================

-- Highest amount invoice

SELECT * FROM invoices
WHERE amount = (
	SELECT MAX(amount) FROM invoices);

-- Lowest amount invoice

SELECT * FROM invoices
WHERE amount = (SELECT MIN(amount) FROM invoices);

-- Total amount by all invoices

SELECT SUM(amount) FROM invoices;

-- Total earnings where status is paid

SELECT SUM(amount) FROM invoices
WHERE payment_status="Paid";

-- Total pending payments

SELECT SUM(amount) FROM invoices
WHERE payment_status="Pending";

-- Total number of invoices that user has generated

SELECT COUNT(*) FROM INVOICES;

-- Total number of paid invoices

SELECT COUNT(*) FROM invoices
WHERE payment_status = "Paid";

-- Total number of unpaid invoices

SELECT COUNT(*) FROM invoices
WHERE payment_status = "Pending";

-- Average invoice amount

SELECT AVG(amount) FROM invoices;

-- All clients with the number of invoices under their name

SELECT client_name, COUNT(invoice_id)
FROM clients c
LEFT JOIN invoices i
ON c.client_id = i.client_id
GROUP BY client_name;

-- Show client name with the total revenue generated from that client

SELECT client_name, SUM(amount)
FROM clients c
JOIN invoices i
ON c.client_id = i.client_id
GROUP BY client_name;

-- Show each invoice number and the number of tasks/items in each invoice

SELECT invoice_number, COUNT(item_id)
FROM invoices i
JOIN invoice_items ii
ON i.invoice_id = ii.invoice_id
GROUP BY invoice_number;

-- Find the top 3 clients who have paid the highest total amount.

SELECT client_name, SUM(amount)
FROM clients c
JOIN invoices i
ON i.client_id = c.client_id
WHERE payment_status = "Paid"
GROUP BY client_name
ORDER BY SUM(amount) DESC
LIMIT 3;

-- Show clients with no invoice

SELECT client_name, invoice_number
FROM clients c
LEFT JOIN invoices i
On c.client_id = i.client_id
WHERE i.invoice_id IS NULL;

-- Show invoices whose amount is greater than the average invoice amount.

SELECT invoice_number, amount
FROM invoices
WHERE amount >
(
SELECT AVG(amount)
FROM invoices
);