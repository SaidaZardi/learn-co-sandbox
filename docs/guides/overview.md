# Documentation Overview

This project currently contains no code. This guide explains how to document public APIs, functions, and components once implemented.

## What counts as "public"?
- Anything exported from a package/module
- HTTP endpoints or CLI commands intended for external use
- UI components consumed by other packages/apps

## Structure
- `docs/api`: Generated reference docs
- `docs/guides`: How to document and maintain docs
- `docs/examples`: Practical usage examples

## Style Conventions
- Prefer Markdown for portability
- Use concise, example-driven documentation
- Include parameter/return types, edge cases, and error semantics

## Versioning
- Keep docs versioned with code
- Update docs in the same PR as API changes
