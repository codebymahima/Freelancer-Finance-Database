USE freelancer_finance;

SHOW tables;

INSERT INTO users (email)
VALUES
('mahima@example.com'),
('aarav@example.com'),
('riya@example.com'),
('yash@example.com');

SELECT * FROM users;

INSERT INTO clients (user_id, client_name, client_email)
VALUES
(1, 'Nova Digital', 'contact@novadigital.com'),
(1, 'PixelCraft Studio', 'hello@pixelcraft.com'),
(2, 'BluePeak Consulting', 'finance@bluepeak.com'),
(2, 'GreenLeaf Media', 'accounts@greenleaf.com'),
(3, 'TechSphere Labs', 'billing@techsphere.com'),
(4, 'BrightPath Education', 'admin@brightpath.com');


SELECT * FROM clients;


INSERT INTO invoices
(client_id, invoice_number, amount, status, payment_status, due_date, notes)
VALUES
(1, 'INV-001', 25000.00, 'Completed', 'Paid', '2026-07-10', 'Landing page development'),
(1, 'INV-002', 18000.00, 'Completed', 'Unpaid', '2026-07-20', 'Website redesign'),
(2, 'INV-003', 32000.00, 'In Progress', 'Pending', '2026-08-05', 'E-commerce website'),
(3, 'INV-004', 15000.00, 'Completed', 'Paid', '2026-06-30', 'Dashboard UI design'),
(4, 'INV-005', 22000.00, 'In Progress', 'Pending', '2026-08-15', 'Social media dashboard'),
(5, 'INV-006', 45000.00, 'Completed', 'Paid', '2026-07-01', 'Backend API integration'),
(6, 'INV-007', 12000.00, 'Draft', 'Unpaid', '2026-08-20', 'Student portal design');


INSERT INTO invoice_items
(invoice_id, description, hours, rate, amount)
VALUES
(1, 'UI Design', 20, 500, 10000),
(1, 'React Development', 30, 500, 15000),

(2, 'UI Audit', 10, 400, 4000),
(2, 'Frontend Redesign', 28, 500, 14000),

(3, 'Product Page Development', 30, 600, 18000),
(3, 'Cart and Checkout', 20, 700, 14000),

(4, 'Dashboard Wireframes', 10, 500, 5000),
(4, 'Dashboard Development', 20, 500, 10000),

(5, 'Analytics Interface', 20, 600, 12000),
(5, 'Report Generation Module', 20, 500, 10000),

(6, 'API Development', 40, 750, 30000),
(6, 'Database Integration', 20, 750, 15000),

(7, 'Portal UI Design', 12, 500, 6000),
(7, 'Frontend Setup', 12, 500, 6000);

INSERT INTO clients (user_id, client_name, client_email)
VALUES
(1, 'infotech solutions', 'contact@infotech.com');

INSERT INTO invoices
(client_id, invoice_number, amount, status, payment_status, due_date, notes)
VALUES
(7, 'INV-008', 28000.00, 'Completed', 'Paid', '2026-08-10', 'Landing page development');




