# TLS

TLS terminates at an ingress or load balancer in production. For a standalone host, mount certificates read-only, add a `listen 8443 ssl` server, set `ssl_certificate` and `ssl_certificate_key`, and redirect HTTP to HTTPS. Use ACME/cert-manager; never commit private keys.
