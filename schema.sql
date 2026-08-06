CREATE DATABASE freelancer_finance;


USE freelancer_finance;


CREATE TABLE users(
id INT PRIMARY KEY AUTO_INCREMENT,
email VARCHAR(255) NOT NULL UNIQUE,
create_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP); 

ALTER TABLE users
RENAME COLUMN id TO user_id;

ALTER TABLE users
RENAME COLUMN create_at TO created_at;


CREATE TABLE clients(
client_id INT PRIMARY KEY AUTO_INCREMENT,
user_id INT NOT NULL,
client_name VARCHAR(150) NOT NULL,
client_email VARCHAR(255),
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

CONSTRAINT fk_clients_user
FOREIGN KEY(user_id)
REFERENCES users(user_id)
ON DELETE CASCADE);



CREATE TABLE invoices(
invoice_id INT AUTO_INCREMENT PRIMARY KEY,
client_id INT NOT NULL,
invoice_number VARCHAR(50) NOT NULL UNIQUE,
amount DECIMAL(10,2) NOT NULL,
status VARCHAR(30) DEFAULT 'Pending',
payment_status VARCHAR(30) DEFAULT 'unpaid',
due_date DATE,
notes TEXT,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,


CONSTRAINT fk_invoices_client
    FOREIGN KEY (client_id)
    REFERENCES clients(client_id)
    ON DELETE CASCADE
);



CREATE TABLE invoice_items (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    invoice_id INT NOT NULL,
    description VARCHAR(255) NOT NULL,
    hours DECIMAL(8, 2),
    rate DECIMAL(10, 2),
    amount DECIMAL(10, 2) NOT NULL,

    CONSTRAINT fk_items_invoice
    FOREIGN KEY (invoice_id)
    REFERENCES invoices(invoice_id)
    ON DELETE CASCADE
);

SHOW TABLES;


