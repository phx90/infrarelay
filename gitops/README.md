# GitOps

Install Argo CD locally with `kubectl create namespace argocd` and the version-pinned upstream install manifest, then apply an Application. Development auto-syncs, prunes and self-heals; production requires a manual sync. CI updates only `gitops/environments/development/values.yaml` after publishing an immutable image. Argo CD records sync history; roll back with `argocd app rollback <app> <history-id>`.

```text
Code -> Pull request -> Tests -> Container registry -> Git values commit -> Argo CD -> Kubernetes
```

Secrets are deliberately absent. Use External Secrets/Sealed Secrets or create `infrarelay-secrets` out-of-band.
