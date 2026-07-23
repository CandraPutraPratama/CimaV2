# Cima Group V2 Database Specification

## Purpose

This document defines the database standards for Cima Group V2.

It does not define SQL implementation.

Instead, it establishes the conventions that every table, column, relationship, and migration must follow.

This document is the reference for creating `schema.sql`.

---

# Database Engine

Database

- PostgreSQL

Platform

- Supabase

---

# Primary Key

Every table must use:

- UUID

Column name:

- id

Example

```
id UUID PRIMARY KEY
```

---

# Foreign Key

Foreign keys use the naming convention:

```
brand_id

category_id

product_id

option_template_id
```

Rules

- Always reference parent table ID.
- Always use snake_case.
- Never abbreviate names.

---

# Timestamp

Every table contains:

```
created_at

updated_at
```

Rules

- created_at is set when data is created.
- updated_at is updated automatically whenever data changes.

---

# Naming Convention

Tables

- plural
- snake_case

Examples

```
brands

products

categories

option_templates
```

Columns

- snake_case

Examples

```
image_url

created_at

is_active

sort_order
```

---

# Money

All prices use:

```
INTEGER
```

Unit:

Rupiah

Example

```
25000
```

Never use:

- FLOAT
- DOUBLE

---

# Boolean

Boolean columns begin with:

```
is_
```

Examples

```
is_active

is_required

is_default
```

---

# Sorting

Display order uses:

```
sort_order
```

Never use:

```
position

ordering
```

---

# Images

Image columns use:

```
image_url
```

Images are stored in:

Supabase Storage

Database stores only URLs.

---

# Status

Inactive data should remain in the database.

Use:

```
is_active
```

instead of deleting records whenever possible.

---

# Delete Rules

Default:

```
ON DELETE RESTRICT
```

Reason:

Prevent accidental deletion of related data.

Example

Brand cannot be deleted while Products still exist.

---

# Update Rules

Default:

```
ON UPDATE CASCADE
```

Reason:

Maintain referential integrity.

---

# Nullable Rules

Only optional information may be nullable.

Examples

```
description

image_url
```

Business-critical relationships should never be nullable.

---

# Default Values

Examples

```
created_at = NOW()

is_active = TRUE

sort_order = 0
```

---

# Normalization

Database should follow Third Normal Form (3NF).

Avoid duplicate data unless there is a clear performance benefit.

Example

Product stores:

- brand_id
- category_id

Although Brand can be inferred from Category, storing brand_id is allowed for simpler queries and better performance.

---

# Constraints

Use constraints whenever possible.

Examples

- Foreign Key
- UNIQUE
- NOT NULL
- CHECK

Business rules should be enforced by both the application and the database whenever appropriate.

---

# Source of Truth

The database is the single source of truth.

Business logic belongs to the Service Layer.

Presentation logic belongs to the UI Layer.

Repositories only perform data access.

---

# Future Considerations

The following may be added in future versions:

- Row Level Security (RLS)
- Audit Logs
- Soft Delete
- Full Text Search
- Database Functions
- Triggers

These are intentionally excluded from the MVP to keep the system simple.