# Cima Group V2 Entity Relationship Diagram (ERD)

## Purpose

This document defines the relationships between business entities in Cima Group V2.

It focuses on how entities are connected conceptually before translating them into database tables.

This document is the foundation for the database schema.

---

# Overview

Cima Group V2 is built around several core business entities.

Each entity has a specific responsibility and is connected to other entities through well-defined relationships.

The ERD represents the business model, not the implementation details.

---

# Entity List

The current entities are:

- Brand
- Outlet
- Category
- Product
- Option Template
- Option Group
- Option Choice
- Voucher
- Settings

---

# Relationships

## Brand → Outlet

Relationship

```
1 : N
```

Description

One Brand can have many Outlets.

Each Outlet belongs to exactly one Brand.

---

## Brand → Category

Relationship

```
1 : N
```

Description

One Brand can have many Categories.

Each Category belongs to exactly one Brand.

---

## Brand → Product

Relationship

```
1 : N
```

Description

One Brand can have many Products.

Each Product belongs to exactly one Brand.

Although Product also belongs to a Category, `brand_id` is stored directly on Product to simplify queries and improve performance.

---

## Brand → Voucher

Relationship

```
1 : N
```

Description

One Brand can have multiple Vouchers.

Each Voucher belongs to one Brand.

---

## Brand → Settings

Relationship

```
1 : 1
```

Description

Each Brand has exactly one Settings record.

Settings contain brand-specific configurations.

---

## Category → Product

Relationship

```
1 : N
```

Description

One Category contains many Products.

Each Product belongs to one Category.

---

## Product → Option Template

Relationship

```
N : 1
```

Description

Many Products may use the same Option Template.

Each Product uses exactly one Option Template.

This allows reusable option configurations across multiple products.

---

## Option Template → Option Group

Relationship

```
1 : N
```

Description

One Option Template contains many Option Groups.

Each Option Group belongs to one Option Template.

---

## Option Group → Option Choice

Relationship

```
1 : N
```

Description

One Option Group contains many Option Choices.

Each Option Choice belongs to one Option Group.

---

# Cardinality Summary

| Parent | Child | Relationship |
|---------|-------|--------------|
| Brand | Outlet | 1 : N |
| Brand | Category | 1 : N |
| Brand | Product | 1 : N |
| Brand | Voucher | 1 : N |
| Brand | Settings | 1 : 1 |
| Category | Product | 1 : N |
| Product | Option Template | N : 1 |
| Option Template | Option Group | 1 : N |
| Option Group | Option Choice | 1 : N |

---

# Business Rules

## Brand

Owns:

- Outlets
- Categories
- Products
- Vouchers
- Settings

---

## Category

Owns:

- Products

---

## Product

Uses:

- One Category
- One Option Template

Product does not own options directly.

---

## Option Template

Owns:

- Option Groups

---

## Option Group

Owns:

- Option Choices

---

## Voucher

Belongs to one Brand.

Voucher does not know Products or Categories directly.

Voucher only defines discount rules.

---

## Settings

Each Brand has one Settings record.

Settings store application configuration, not business data.

---

# Business Relationship Diagram

```text
Brand
│
├──────────────┐
│              │
│              │
▼              ▼
Outlet      Category
                │
                ▼
            Product
                │
                ▼
        Option Template
                │
                ▼
          Option Group
                │
                ▼
         Option Choice

Brand
 │
 ├──── Voucher

Brand
 │
 └──── Settings
```

---

# Future Entities

The following entities will be introduced during the transaction phase and are intentionally excluded from the current ERD:

- Cart
- Cart Item
- Order
- Order Item
- Order Item Option

These entities represent runtime transaction data and will be documented separately.

---

# Notes

This ERD represents the business structure of Cima Group V2.

It intentionally omits:

- Column definitions
- Data types
- SQL syntax
- Indexes
- Constraints

Those details are documented in:

- `06-Database.md`
- `database/schema.sql`