# sqlbox

A small SQLite learning database with relational sample data and practical query exercises.

## Features

- Customers, products, orders, and order-item schema with constraints
- Fictional seed data
- Examples of joins, aggregation, subqueries, and transactions

## Requirements

SQLite 3. No external packages are required.

## Installation

Install SQLite if it is not already available, then open a terminal in this folder.

## Usage

```bash
sqlite3 shop.db < schema.sql
sqlite3 shop.db < exercises.sql
```

The transaction example in `exercises.sql` intentionally rolls back its sample insert.

## Author

Astafofo — [GitHub](https://github.com/astafofo) · [Website](https://astafofo-site.vercel.app)
