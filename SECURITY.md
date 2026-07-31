# Security policy

## Supported versions

Only the latest release receives security fixes.

## Reporting

Do not open a public issue. Use GitHub private vulnerability reporting. Include impact, reproduction and a minimal proof of concept. Expect acknowledgement within five business days.

## Secret management

No production secret belongs in Git, images, logs or Terraform variables. Use GitHub environments for CI, External Secrets/Sealed Secrets for Kubernetes and AWS Secrets Manager for RDS. Rotate immediately after suspected exposure, revoke the old credential, update consumers and audit access.

The project applies non-root/read-only containers, dropped capabilities, restricted service accounts, NetworkPolicies, encrypted managed storage, input validation, rate limits, secure headers, immutable image tags, pinned CI actions, dependency review, CodeQL, Gitleaks and Trivy.
