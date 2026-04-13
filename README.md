\# OrbitalStack DevOps Assignment

## Overview

This project implements a production-oriented DevOps workflow for an IoT platform designed to manage 1,000–50,000 devices at scale.

Core services:
- mqtt-broker
- telemetry-ingestor
- ota-controller
- device-api

Deployed using Kubernetes (Helm), GitOps via ArgoCD, and AWS infra via Terraform.

---

## Architecture

Devices → MQTT Broker → Telemetry Ingestor → TimescaleDB  
Users → Device API → OTA Controller

---

## Local Setup

```bash
kind create cluster --config kind/cluster.yaml
bash scripts/bootstrap-cluster.sh
```

Login to ArgoCD and sync apps.

---

## GitOps Flow

1. Build image (GitHub Actions)
2. Update Helm values
3. Commit changes
4. ArgoCD auto-sync (staging)
5. Manual approval (production)

---

## Observability

- Prometheus
- Grafana
- Loki

---

## Security

- Network Policies
- No plaintext secrets
- Restricted DB access

---

## Disaster Recovery

- Recreate infra via Terraform
- ArgoCD resync
- Restore DB backups

---

## Focus

- Stability (OOM prevention)
- Safe OTA rollout
- Autoscaling (HPA)
- GitOps workflow
