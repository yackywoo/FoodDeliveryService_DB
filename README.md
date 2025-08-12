# Food Delivery Service Database Project

## Overview
This project is a relational database system designed to support the operations of a food delivery service.  
It manages customers, restaurants, menus, orders, delivery tracking, and payment processing.

## Features
- **Customer & Profile Management**: Stores customer contact details, saved delivery addresses, and payment methods.
- **Restaurant Management**: Maintains restaurant profiles, cuisine categories, and menu items with descriptions, prices, and availability.
- **Order Processing**: Tracks order details, items ordered, special instructions, and cost breakdowns (subtotal, delivery fees, taxes).
- **Delivery Tracking**: Assigns drivers, monitors delivery status, and records delivery personnel availability.
- **Historical Data**: Maintains order history for customers.

## Implementation
1. **Entity & Attribute Identification**  
   Defined all core entities (e.g., `Customer`, `Driver`, `Restaurant`, `MenuItem`, `Orders`) with their attributes, primary keys, and foreign keys.  
   Refer to `Entities_Attributes_FDS.pdf` for a complete list.
   
2. **Database Design**  
   Created an Entity-Relationship Diagram (ERD) to model relationships, cardinalities, and participation constraints.  
   See `ERD_FDS.pdf`.

3. **Database Creation in SQL**  
   - Implemented schema with proper constraints using MySQL (`Sample_Data_FDS.sql`).
   - Populated tables with sample data for testing.
   
4. **Query Development**  
   Wrote and tested 10 example SQL queries to retrieve common operational data such as:
   - Orders for a specific customer
   - Menu items by restaurant
   - Most popular menu items  
   See `Sample_Queries_FDS.sql`.

## Attached Files
- `Entities_Attributes_FDS.pdf` – List of entities, attributes, primary keys, and foreign keys.
- `ERD_FDS.pdf` – Entity-Relationship Diagram.
- `Sample_Data_FDS.sql` – SQL script to create and populate the database.
- `Sample_Queries_FDS.sql` – Example SQL queries for data retrieval.

---
