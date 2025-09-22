E-commerce Database Schema
This project is a complete relational database schema for a simple e-commerce store, designed using MySQL. It serves as a foundational backend for a web application, demonstrating key database concepts like normalization, constraints, and various types of relationships.

Database Schema
The database consists of five tables designed to store information about customers, products, and orders.

Customers: Stores basic customer information such as names and a unique email.

CustomerAddresses: Manages customer shipping addresses, maintaining a one-to-one relationship with the Customers table.

Products: Holds details about each product, including its name, price, and current stock level.

Orders: Records each order placed by a customer.

OrderItems: A crucial junction table that resolves the many-to-many relationship between Orders and Products. It details which products are in a specific order.

Key Relationships
The schema is built with the following relationships to ensure data integrity and a logical structure:

One-to-One: A Customer can have one CustomerAddresses record. This is enforced by a UNIQUE constraint on the CustomerID foreign key in the CustomerAddresses table.

One-to-Many: One Customer can have many Orders. This is handled by the CustomerID foreign key in the Orders table.

Many-to-Many: An Order can contain many Products, and a Product can be part of many Orders. This is resolved by the OrderItems table, which links the two tables using their primary keys.

How to Use
To set up this database, you'll need a running MySQL server.

Open the File: Access the e_commerce_db.sql file in your editor or Canvas.

Execute the Script: Run the entire script in a MySQL client (such as MySQL Workbench, DBeaver, or the command line). The script will automatically create the ecommerce_db database and all the necessary tables.

Hypothetical API Endpoints
This database design supports common API interactions for an e-commerce platform. For example:

GET /api/products: Retrieves all products.

POST /api/customers: Creates a new customer record.

GET /api/orders/{id}: Fetches a specific order and its items by joining the Orders and OrderItems tables.