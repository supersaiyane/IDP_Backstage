# SRE Guardrails – IDP Portal

This document summarizes the guardrails enforced by the IDP.

---

## 1. Security Guardrails
- ❌ No public S3 buckets (OPA + Custodian)
- ✅ Mandatory labels: owner, team, environment, cost-center
- ✅ Enforce namespace quotas (pods, CPU, memory)
- ✅ Restrict instance types (only approved EC2 sizes)

---

## 2. Cost Guardrails
- 💰 Infracost estimate shown before provisioning
- ❌ Block if cost > $100/month without approval
- ✅ Shutdown idle EC2 after 7 days (Custodian)
- ✅ Enforce cost tags (owner, team, cost-center)

---

## 3. Reliability Guardrails
- ✅ Horizontal Pod Autoscaling enabled by default
- ✅ Resource requests/limits enforced via LimitRange
- ✅ SLO burn-rate alerts integrated into Prometheus
- ✅ Golden Signals dashboards auto-provisioned

---

## 4. Approval Workflow Guardrails
- ✅ RDS creation requires approval if > $100/month
- ✅ Public S3 buckets → block + security approval
- ✅ Production namespaces → approval by SRE lead

---

✅ These guardrails balance **developer freedom** with **enterprise governance**.
