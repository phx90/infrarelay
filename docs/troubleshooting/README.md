# Troubleshooting

| Symptom | Check | Resolution |
|---|---|---|
| API remains unhealthy | `docker compose ps` and `docker compose logs api postgres` | Verify `.env` database values match Postgres and port 3000 is internal only. |
| Grafana has no metrics | Prometheus targets at `localhost:9090/targets` | Confirm API health and the shared `backend` network. |
| Grafana has no logs | `docker compose logs promtail loki` | Docker Desktop must expose its socket and container log directory. On rootless Docker, adjust mounts. |
| Ingress does not resolve | `kubectl get ingress -n infrarelay` | Add `127.0.0.1 infrarelay.local` to the hosts file and wait for ingress-nginx. |
| Helm pod cannot start | `kubectl describe pod -n infrarelay` | Create `infrarelay-secrets` or use `scripts/deploy.sh`. |
| Terraform requests AWS credentials | Default validation should not plan providers | `validate` is offline schema validation; `plan/apply` requires a configured AWS account and may cost money. |
