# Architecture Decision Records (ADR)

## Purpose

This document records important architectural decisions made during the development of Cima Group V2.

Each decision includes the context, the chosen solution, and the reason behind it.

Architecture decisions should only change through discussion and review.

---

# ADR-001

## Title

Feature-Based Architecture

### Status

Accepted

### Context

The previous version mixed unrelated features into the same modules, making maintenance difficult.

### Decision

The project will use a feature-based folder structure.

Each feature owns its:

- Components
- Services
- Repositories
- Types
- Validation

### Consequences

Pros

- Better scalability
- Better ownership
- Easier maintenance

Cons

- Slightly more folders

---

# ADR-002

## Title

Layered Architecture

### Status

Accepted

### Context

Business logic should not be mixed with UI or database access.

### Decision

Use the following layers:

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

### Consequences

Pros

- Clear responsibilities
- Easier testing
- Reusable business logic

Cons

- More files

---

# ADR-003

## Title

Reusable Option Templates

### Status

Accepted

### Context

Many products share the same customization options.

Duplicating options for every product increases maintenance cost.

### Decision

Products reference one Option Template.

Option Templates contain:

- Option Groups
- Option Choices

### Consequences

Pros

- Reusable configuration
- Consistent options
- Easier updates

Cons

- Slightly more relationships

---

# ADR-004

## Title

Store Prices as INTEGER

### Status

Accepted

### Context

Currency values should avoid floating-point precision issues.

### Decision

All monetary values use INTEGER.

Unit:

Rupiah

Example

```
25000
```

### Consequences

Pros

- Accurate calculations
- Simpler queries

Cons

- Decimal currencies require conversion

---

# ADR-005

## Title

Product Stores brand_id

### Status

Accepted

### Context

Brand can be derived through Category.

However, frequent queries filter Products by Brand.

### Decision

Store both:

- brand_id
- category_id

on the Product entity.

### Consequences

Pros

- Simpler queries
- Better performance
- Clear ownership

Cons

- Small amount of duplicated information

---

# ADR-006

## Title

Business Logic Lives in Services

### Status

Accepted

### Context

Mixing business rules into repositories or UI reduces maintainability.

### Decision

Business rules belong only to the Service layer.

Repositories perform data access only.

### Consequences

Pros

- Easier testing
- Better separation of concerns
- Cleaner codebase

Cons

- Additional abstraction

---

# Future ADRs

New architecture decisions should follow the same format:

- Context
- Decision
- Consequences

This ensures architectural changes remain documented over time.