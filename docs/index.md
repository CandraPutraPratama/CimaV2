# Cima Group V2 Documentation

## Overview

Welcome to the official documentation for Cima Group V2.

This documentation is the single source of truth for the project architecture, business rules, coding standards, and implementation guidelines.

Every developer and every AI assistant working on this project **must read this documentation before writing any code.**

---

# Documentation Order

Read the documentation in the following order.

1. 02-Constitution.md
2. 03-Architecture.md
3. 04-ERD.md
4. 05-Database.md
5. 01-Vision.md
6. 09-ADR.md
7. 11-Coding-Standards.md
8. 12-AI-Rules.md

After understanding those documents, continue with:

- 06-Domain.md
- 07-Feature-Spec.md
- 08-Roadmap.md
- 10-Definition-of-Done.md

---

# Project Philosophy

Cima Group V2 is built around one core philosophy:

> The application is driven by data, not by hardcoded logic.

The application should never contain business logic that depends on a specific brand, product, or menu.

Instead, every behavior should come from database configuration.

---

# Documentation Rules

Whenever an architecture decision changes:

1. Update the documentation.
2. Update the database specification.
3. Update implementation.

Never update implementation first.

---

# Golden Rule

Documentation is always considered the source of truth.

If implementation and documentation are different,
the documentation must be reviewed before changing the implementation.