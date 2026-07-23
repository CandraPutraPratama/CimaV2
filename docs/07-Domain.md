# Cima Group V2 Domain Model

## Purpose

This document defines the business domains of Cima Group V2.

A Domain represents a business concept, not a database table and not a React component.

Every Feature, Service, Repository, and Database table must originate from one of these Domains.

---

# Domain Overview

Cima Group V2 consists of the following business domains.

- Brand
- Outlet
- Category
- Product
- Option Template
- Voucher
- Cart
- Checkout
- Settings

Each Domain has a single responsibility.

---

# Brand Domain

## Responsibility

Represents one business brand.

Examples

- Fore
- Tomoro
- Kopi Kenangan

Brand owns:

- Outlets
- Categories
- Products
- Option Templates
- Vouchers
- Settings

Brand never contains business logic.

---

# Outlet Domain

Represents one pickup location.

Responsibilities

- Store outlet information
- Belongs to exactly one Brand

---

# Category Domain

Represents product grouping.

Responsibilities

- Organize Products
- Belongs to one Brand

---

# Product Domain

Represents one purchasable menu.

Responsibilities

- Store product information
- Belongs to one Category
- Uses one Option Template

Product never owns Options directly.

---

# Option Template Domain

Represents reusable option configuration.

Responsibilities

- Group customer customization
- Shared by multiple Products

Contains:

- Option Groups
- Option Choices

---

# Voucher Domain

Represents pricing rules.

Responsibilities

- Validate voucher
- Define discount configuration

Voucher never calculates totals.

Calculation belongs to Checkout.

---

# Cart Domain

Represents temporary customer selections.

Responsibilities

- Store selected Products
- Store selected Options
- Calculate subtotal

Cart is temporary data.

---

# Checkout Domain

Represents the ordering workflow.

Responsibilities

- Validate Cart
- Apply Voucher
- Calculate Total
- Generate WhatsApp Order

Checkout is the only Domain allowed to coordinate multiple Domains.

---

# Settings Domain

Represents application configuration.

Examples

- WhatsApp Number
- Business Hours
- Social Media
- Banner

---

# Domain Relationships

Brand

├── Outlet

├── Category

│       └── Product

│               └── Option Template

├── Voucher

└── Settings

---

# Domain Rules

Every Domain:

- has one responsibility
- owns its own Service
- owns its own Repository
- owns its own Types
- owns its own Validation

Domains must communicate through Services.

---

# Domain Independence

Domains should remain independent whenever possible.

A Product should never directly depend on Voucher.

A Voucher should never directly depend on Product.

Checkout is responsible for coordinating them.

---

# Goal

The Domain Model should remain stable even if:

- Database changes
- UI changes
- Framework changes
- Storage changes

Business concepts should outlive implementation details.