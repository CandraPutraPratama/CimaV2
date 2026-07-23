# Glossary

## Purpose

This document defines the official terminology used throughout Cima Group V2.

Every document, source code, database table, API, and AI assistant must use these definitions consistently.

If a term is not defined here, it should not become an official project term until it is reviewed and added.

---

# Business Terms

## Brand

A business entity that owns products, outlets, vouchers, categories, and option templates.

Examples:

- Fore
- Tomoro
- Kopi Kenangan

A Brand is never hardcoded inside the application.

---

## Outlet

A physical pickup location that belongs to exactly one Brand.

Examples:

- Fore Puri
- Tomoro Lippo Mall
- Kopi Kenangan Daan Mogot

One Brand can have many Outlets.

---

## Category

A logical grouping of Products.

Examples:

- Coffee
- Tea
- Pastry

Categories belong to one Brand.

---

## Product

A purchasable menu item.

Examples:

- Americano
- Latte
- Matcha Latte

A Product belongs to one Category.

A Product uses one Option Template.

A Product never directly owns Options.

---

## Option Template

A reusable configuration shared by multiple Products.

Examples:

- Coffee Basic
- Coffee Milk
- Tea Basic

One template contains multiple Option Groups.

---

## Option Group

A group of customer choices inside an Option Template.

Examples:

- Temperature
- Sweetness
- Cup Size

One Option Group contains multiple Option Choices.

---

## Option Choice

A selectable value inside an Option Group.

Examples:

- Hot
- Ice
- Large
- 50%

Each choice may contain an additional price.

---

## Voucher

A pricing rule that affects the checkout total.

Examples:

- 25% Discount
- Rp20.000 Discount

Voucher behavior is determined by configuration.

Never by hardcoded logic.

---

## Cart

A temporary collection of Products selected by the customer.

The Cart is not permanent data.

---

## Checkout

The process of validating the cart, calculating totals, applying vouchers, and generating the WhatsApp order.

---

# Technical Terms

## Repository

Responsible only for reading and writing data.

Repositories never contain business rules.

---

## Service

Responsible for business logic.

Services never contain UI code.

---

## Feature

A self-contained business module.

Examples:

- Product
- Voucher
- Checkout

---

## Shared Component

A reusable UI component used across multiple Features.

Examples:

- Button
- Modal
- Table

---

## Business Rule

A rule that determines how the system behaves.

Examples:

- Voucher minimum purchase
- Required options
- Extra price calculation

Business Rules belong in Services.

---

## Source of Truth

The single authoritative place where data is defined.

For Cima Group V2:

Database is the Source of Truth.

---

# Documentation Terms

## Blueprint

The complete documentation describing the architecture of the project.

---

## ADR

Architecture Decision Record.

A document explaining why a technical decision was made.

---

## Definition of Done

A checklist that determines whether a module is considered complete.

---

## MVP

Minimum Viable Product.

The smallest version of the application that delivers business value.

---

# Rule

Every future document must use the terminology defined in this Glossary.