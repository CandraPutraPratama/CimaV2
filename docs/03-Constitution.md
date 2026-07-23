# Cima Group V2 Constitution

## Purpose

This document defines the fundamental principles that govern every architectural and implementation decision in Cima Group V2.

Every developer, contributor, and AI assistant must follow these rules.

If implementation conflicts with this Constitution, the implementation must be reviewed.

---

# Scope

This Constitution applies to:

- Documentation
- Database Design
- Backend
- Frontend
- AI-generated Code
- Future Features

---

# Core Philosophy

Cima Group V2 is designed as a data-driven platform.

Business behavior must come from configuration and database data.

Never from hardcoded application logic.

---

# Constitutional Articles

## Article 1 — Database is the Source of Truth

All business data must originate from the database.

Source code must never become the primary source of business configuration.

---

## Article 2 — Generic First

Whenever possible, implement generic solutions.

Avoid creating implementations that only work for one Brand or one Product.

Bad Example

- ForeCheckout
- TomoroProduct
- handleSaveFore()

Good Example

- CheckoutService
- ProductRepository
- ProductForm

---

## Article 3 — No Hardcoded Business Logic

Business behavior must never depend on brand names, product names, or menu names.

Forbidden examples:

if (brand === "fore")

if (product.name === "Americano")

Instead, behavior must be determined by database configuration.

---

## Article 4 — Separation of Responsibilities

Each layer has exactly one responsibility.

UI

Responsible only for rendering.

Repository

Responsible only for data access.

Service

Responsible only for business rules.

Database

Responsible only for storing data.

---

## Article 5 — UI Must Stay Dumb

UI components should never contain business calculations.

Business calculations belong to Services.

---

## Article 6 — Reuse Before Rewrite

Before creating new components, check whether an existing solution can be reused.

Duplicate implementations are forbidden.

---

## Article 7 — Single Responsibility

Every file should have one clear responsibility.

Large files should be divided into smaller modules.

---

## Article 8 — Documentation First

Architecture changes must be documented before implementation.

Documentation is part of the product.

---

## Article 9 — Consistency Over Cleverness

Prefer simple and predictable solutions.

Avoid unnecessary complexity.

Readable code is more valuable than clever code.

---

## Article 10 — Architecture Before Implementation

When encountering architectural problems:

Do not patch the implementation.

Fix the architecture first.

Then continue development.

---

# Non-Negotiable Rules

The following rules must never be violated.

- No hardcoded Brand logic.
- No duplicated business logic.
- No direct database access inside UI.
- No business logic inside React Components.
- No JSON used as the primary structure for business entities.
- No implementation that bypasses Repository and Service layers.

---

# Amendment Process

This Constitution may evolve.

However, changes must follow this order:

1. Update Documentation
2. Review Architecture
3. Review Database
4. Update Implementation

Implementation must never become the driver of architecture.

---

# Final Principle

A temporary shortcut should never become permanent architecture.

When a design problem is discovered, improve the design instead of adding another workaround.