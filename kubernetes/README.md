# Kubernetes local

`make k8s-create` creates a Kind cluster and installs ingress-nginx. `make k8s-deploy` loads the local image and installs the Helm development release. Roll back with `helm rollback infrarelay <revision> -n infrarelay`. The raw `base.yaml` is a readable reference; Helm is the deployment source of truth.
