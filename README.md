# Restaurant Reservation & Order Management System

A web-based restaurant management system built with **ASP.NET Core MVC** and **Microsoft SQL Server**. Customers can browse the menu, add products to a cart and place orders. Administrators can manage tables, reservations and orders, and view sales statistics.

Team project for the **Database Management Systems** course at Adana Alparslan Türkeş Science and Technology University (2026).

## Features

- Customer and admin logins (session-based, role-separated)
- Menu page with products by category and a shopping cart
- Live table tracking: free tables in green, occupied tables in red
- Order details per table with automatic total calculation
- Table reservations with guest count and date/time
- Order archive: closing a table moves its orders to archive tables instead of deleting them
- Reports from archived data: daily revenue, best-selling products, waiter performance, table usage

## Tech Stack

| Layer | Technology |
| --- | --- |
| Backend | C#, ASP.NET Core MVC |
| Database | Microsoft SQL Server, T-SQL |
| Frontend | Razor Views, HTML, CSS, Bootstrap |
| Design | ER diagram (ERDPlus), normalization to 3NF |

## Database Design

The database has 9 tables, normalized to **Third Normal Form (3NF)**.

```mermaid
erDiagram
    Customer ||--o{ Reservation : makes
    DiningTable ||--o{ Reservation : "is booked in"
    DiningTable ||--o{ Orders : has
    Waiter ||--o{ Orders : serves
    Orders ||--|{ Order_Item : contains
    Product ||--o{ Order_Item : "ordered as"
    ArchivedOrders ||--|{ ArchivedOrderItems : contains

    Customer {
        int customer_id PK
        nvarchar full_name
        nvarchar phone
        nvarchar email
        nvarchar password
    }
    DiningTable {
        int table_id PK
        int table_no
        int capacity
    }
    Waiter {
        int waiter_id PK
        nvarchar full_name
    }
    Product {
        int product_id PK
        nvarchar product_name
        decimal price
        nvarchar category_name
    }
    Orders {
        int order_id PK
        int table_id FK
        int waiter_id FK
        datetime order_date
    }
    Order_Item {
        int order_item_id PK
        int order_id FK
        int product_id FK
        int quantity
    }
    Reservation {
        int reservation_id PK
        int customer_id FK
        int table_id FK
        datetime date_time
        int guest_count
    }
    ArchivedOrders {
        int archived_order_id PK
        int order_id
        int table_id
        int waiter_id
        decimal total_price
        datetime order_date
        datetime closed_date
    }
    ArchivedOrderItems {
        int archived_item_id PK
        int archived_order_id
        int product_id
        int quantity
        decimal price
    }
```

The archive tables keep a snapshot of each closed order (including the price at the time of sale), so reports stay correct even if menu prices change later.

## Screenshots

The pages below are rendered from the application's Razor views with the sample data in `database/RestaurantSystem.sql`.

| Home | Menu |
| --- | --- |
| ![Home](screenshots/01-home.png) | ![Menu](screenshots/02-menu.png) |
| **Shopping cart** | **Customer login** |
| ![Cart](screenshots/03-cart.png) | ![Customer login](screenshots/04-customer-login.png) |
| **Admin login** | **Table tracking** |
| ![Admin login](screenshots/05-admin-login.png) | ![Table tracking](screenshots/06-table-tracking.png) |
| **Table orders** | **Statistics** |
| ![Table orders](screenshots/07-table-orders.png) | ![Statistics](screenshots/08-statistics.png) |
| **Reservations** | |
| ![Reservations](screenshots/09-reservations.png) | |

## Repository Structure

```
restaurant-management-system/
├── src/RestaurantProjem/          # ASP.NET Core MVC application
│   ├── Controllers/               # Home, Menu, Order, Customer, Account (admin), Reservation
│   ├── Data/ApplicationDbContext.cs
│   ├── Models/                    # Entity classes + view models
│   ├── Views/                     # Razor views (.cshtml)
│   ├── wwwroot/css/site.css
│   ├── Program.cs
│   └── appsettings.json           # SQL Server connection string
├── database/
│   ├── RestaurantSystem.sql       # Full schema + sample data
│   └── sample-queries.sql         # Reporting and JOIN query examples
├── docs/
│   ├── Normalization.pdf
│   └── RestaurantSystem.erdplus   # ER diagram (open at erdplus.com)
└── screenshots/
```

## Getting Started

**Requirements:** .NET 9 SDK, Microsoft SQL Server (Express is enough), SQL Server Management Studio.

### 1. Create the database

1. Open `database/RestaurantSystem.sql` in SQL Server Management Studio.
2. The script creates the database files under the default SQL Server data folder (`MSSQL17.MSSQLSERVER`). If your SQL Server version or path is different, update the `FILENAME` paths at the top of the script, or delete the `CREATE DATABASE` block and create an empty `RestaurantSystem` database first.
3. Run the script. It creates all tables, keys and sample data.

### 2. Run the application

1. Check the connection string in `src/RestaurantProjem/appsettings.json`. For SQL Server Express use `Server=localhost\\SQLEXPRESS`.
2. Run:

```bash
cd src/RestaurantProjem
dotnet run
```

3. Open the URL shown in the terminal.

| Role | Login |
| --- | --- |
| Admin | username `admin`, password `123` |
| Customer | any customer email from the sample data (e.g. `ahmet@gmail.com`, password `1234`) |

These are demo credentials for a course project. Passwords are stored as plain text, which a production system would replace with hashed passwords and ASP.NET Core Identity.

## Team

| Member | Main focus |
| --- | --- |
| Cennet Meryem Şanlı | Database design, SQL queries and optimization, project report |
| Bilgesu Kafa | Core application development and system implementation |
| Enes İbiloğlu | Web interface and integration |

All members contributed to every stage of the project.
