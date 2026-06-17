# Data

This project uses **Northwind**, the classic sample database originally published by Microsoft for Access/SQL Server demos and now maintained as a free, public-domain dataset by the community (a small wholesale food distributor: customers, employees, products, orders, suppliers).

It isn't bundled in this repo to keep things lean, but it's available as a ready-to-import MySQL dump from several well-known community mirrors, for example:

- https://github.com/dalers/mywind (MySQL version used for this analysis)
- https://github.com/pthom/northwind_psql (PostgreSQL version)

Import the dump into MySQL, then run the scripts in `/sql` in order (`01_views.sql` first, since the later scripts query the views it creates).

## Tables used

`customers`, `employees`, `orders`, `order_details`, `products`, `categories`, `suppliers`, `shippers`. Full column list is in the dump's `CREATE TABLE` statements.
