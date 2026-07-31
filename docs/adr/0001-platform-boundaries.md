# ADR 0001: Separate application, delivery and runtime concerns

- Status: Accepted
- Date: 2026-07-31

## Context

The portfolio must remain locally runnable while demonstrating production-oriented delivery.

## Decision

Use a small NestJS workload, Compose for the evaluator path, Helm as the Kubernetes source of truth, Argo CD for reconciliation, and optional Terraform modules for AWS.

## Consequences

The same image travels across environments. Local Postgres and observability are intentionally single-node. Cloud configuration remains safe-by-default but requires production hardening before apply.
