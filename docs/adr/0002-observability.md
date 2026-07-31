# ADR 0002: Use Prometheus, Grafana and Loki

- Status: Accepted
- Date: 2026-07-31

## Decision

Expose native Prometheus metrics and JSON stdout logs, provision Grafana declaratively, and use Loki for low-friction local log aggregation.

## Consequences

No paid service is required. The local stack is not highly available and has no long-term object storage.
