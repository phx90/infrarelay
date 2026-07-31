# Demo guide

1. Copy `.env.example` to `.env`, change the local passwords and run `make compose-up`.
2. Show `/`, `/docs`, create a task with `POST /tasks`, then complete it.
3. Open Grafana; generate traffic and correlate latency panels with request IDs in logs.
4. Run `make test` and explain PR gates.
5. Run `make k8s-create && make k8s-deploy`; inspect probes, HPA, PDB and NetworkPolicy.
6. Run `make terraform-validate`; emphasize that the default configuration creates no cloud resources.
7. Walk through the GitOps Application and the immutable image-tag update in CI.

Capture screenshots only from a running environment and store them under `docs/assets/`; no placeholder claims are included.
