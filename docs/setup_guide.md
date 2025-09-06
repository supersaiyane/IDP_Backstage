# Setup Guide – IDP Portal (Backstage-based)

This guide explains how to install and configure the IDP Portal from scratch.

---

## 1. Prerequisites
- Kubernetes cluster (v1.25+)
- ArgoCD installed in `argocd` namespace
- Helm v3
- Terraform v1.5+
- Node.js 18+ (for Backstage development)
- Docker & registry access (GHCR, ECR, or GCP Artifact Registry)

---

## 2. Deploy Backstage
```bash
cd infra/helm-charts/backstage
helm upgrade --install backstage . -n idp-system --create-namespace -f values.yaml
```

Verify:
```bash
kubectl get pods -n idp-system
```

---

## 3. Deploy Observability Stack
```bash
cd infra/helm-charts/observability
helm upgrade --install observability . -n monitoring --create-namespace -f values.yaml
```

Verify:
```bash
kubectl get svc -n monitoring
```

Access Grafana:
```bash
kubectl port-forward svc/grafana 3000:3000 -n monitoring
```

---

## 4. Deploy Microservice Template
```bash
cd infra/helm-charts/microservice-template
helm upgrade --install sample-service . -n services --create-namespace -f values.yaml
```

---

## 5. Provision Cloud Infra (Terraform)
```bash
cd infra/terraform/vpc
terraform init && terraform apply

cd ../rds
terraform init && terraform apply -var db_password=Secret123!
```

---

## 6. Enable Guardrails
- Deploy OPA Gatekeeper to cluster
- Apply policies from `guardrails/opa-policies/`
- Configure Infracost API key in GitHub Actions
- Enable approval workflow Slack bot

---

## 7. Enable Compliance
Run Cloud Custodian policies:
```bash
custodian run -s compliance/scans compliance/cloud-custodian/s3-no-public.yml
```

---

## 8. Incident Automation
- Configure Alertmanager with `observability/alertmanager/incident-routing.yaml`
- Set up PagerDuty, Slack, and Jira credentials

---

✅ At this point, your IDP Portal is live and enterprise-ready!
