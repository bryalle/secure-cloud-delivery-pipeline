# Secure Cloud Delivery Pipeline

An end-to-end **Shift-Left DevSecOps** reference pipeline demonstrating automated Infrastructure-as-Code (IaC) security gates, secrets detection, SAST/SCA scanning, and container hardening using open-source tools and local cloud emulation (**LocalStack** & **kind**).

> **Note:** Intentional misconfigurations in early commits are used strictly for local testing and demonstrating automated CI/CD security policy enforcement.

## Tech Stack (In Progress)
- **IaC & Local Cloud:** Terraform, LocalStack, Docker / OrbStack
- **Security & Policy Gates:** Checkov, Open Policy Agent (OPA), Gitleaks, Semgrep, Trivy, OWASP ZAP
- **CI/CD & Runtime:** GitHub Actions, Kubernetes (`kind`)