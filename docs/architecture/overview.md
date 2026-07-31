# Architecture

InfraRelay is a Twelve-Factor demonstration service. NestJS exposes stateless HTTP endpoints; PostgreSQL owns durable task data; Nginx provides the edge boundary. Prometheus scrapes application metrics, Promtail forwards Docker JSON logs to Loki, and Grafana queries both. Kubernetes uses probes, controlled rollout, resource boundaries, autoscaling, disruption protection and network isolation.

Production differences are explicit: use managed PostgreSQL, external secret delivery, TLS at ingress/load balancer, a real DNS name, private cluster access and a highly available monitoring stack.

## Runtime decisions

- TypeORM uses schema synchronization only outside production. Production deployments must run reviewed migrations.
- The API is stateless and can scale horizontally.
- PostgreSQL in Compose/Helm is for local demonstration; AWS RDS is the modeled production database.
- GitOps deploys development automatically while production remains approval-gated.
