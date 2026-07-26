# Sprintly Public Infrastructure

Infrastructure-as-code for the public Sprintly deployment.

This repository contains the production delivery stack for Sprintly:

- Terraform for AWS resource management and instance state control
- Kubernetes manifests for frontend, backend, ingress, HPA, TLS, and secrets wiring
- Dockerfiles and Compose files for local development and container builds
- GitHub Actions workflows for CI and production deployment

The runtime is built around Kubernetes with Traefik ingress and cert-manager for HTTPS. The application is split into separate frontend and backend services, each deployed with health probes, resource limits, and rolling updates.

Deployment flow:

- `main` runs CI checks and validates Docker and Kubernetes configuration
- `production` builds and pushes images, then applies the Kubernetes manifests for release