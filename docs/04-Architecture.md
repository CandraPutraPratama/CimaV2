# Cima Group V2 Architecture

## Purpose

This document describes the overall software architecture of Cima Group V2.

It defines how the application is structured, how modules communicate, and where responsibilities belong.

This document is the reference for all implementation decisions.

---

# Architecture Philosophy

Cima Group V2 follows a layered architecture.

Each layer has a single responsibility.

Dependencies always flow downward.

```
UI
        ↓
Feature
        ↓
Service
        ↓
Repository
        ↓
Database
```

No layer may skip another layer.

---

# Layers

## UI Layer

Responsibilities

- Render interface
- Receive user input
- Display data
- Trigger actions

Must never contain:

- Business Rules
- Database Queries

---

## Feature Layer

A Feature represents one business module.

Examples

- Product
- Voucher
- Checkout
- Brand

A Feature coordinates UI and Services.

---

## Service Layer

Responsibilities

- Business Rules
- Validation Flow
- Calculations
- Workflow

Examples

- CheckoutService
- VoucherService
- ProductService

Must never:

- Render UI
- Access React State directly

---

## Repository Layer

Responsibilities

- Read Database
- Write Database

Examples

- ProductRepository
- BrandRepository

Repositories never calculate business logic.

---

## Database Layer

Stores application data.

The database is the Source of Truth.

---

# Dependency Rule

Dependencies always move downward.

```
UI

↓

Feature

↓

Service

↓

Repository

↓

Database
```

Never upward.

---

# Feature-Based Structure

The project is organized by business domains.

Example

```
features/

product/

voucher/

checkout/

brand/
```

Each Feature owns:

- Components
- Service
- Repository
- Types
- Validation

---

# Shared Layer

Reusable modules shared by multiple Features.

Examples

- Button
- Modal
- Input
- Table
- Dialog

---

# Data Flow

Example:

Customer clicks "Add to Cart"

↓

UI

↓

Product Feature

↓

Cart Service

↓

Repository (optional)

↓

Update State

↓

UI Re-render

---

# Guiding Principles

- Database is the Source of Truth.
- Services own Business Rules.
- Repositories own Data Access.
- UI owns Rendering.
- Features own Business Modules.

---

# Architecture Goals

- Easy to maintain
- Easy to extend
- Generic
- Reusable
- Scalable
- Predictable