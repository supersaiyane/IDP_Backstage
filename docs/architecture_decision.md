# Architecture Decision Notes – IDP Portal (Backstage-based)

This document captures the rationale, trade-offs, and justifications for the technology choices in our **Internal Developer Platform (IDP Portal)**.

---

## 1. IDP Framework
**Chosen:** [Backstage (CNCF Project)](https://github.com/backstage/backstage)  
**Why:**
- CNCF incubated, widely adopted in enterprises (Spotify, Netflix, etc.).
- Plugin-based → flexible for extensions (FinOps, Observability, Guardrails).
- OSS → no vendor lock-in, full control over customization.
- Supports **Service Catalog**, **Scaffolder Templates**, **Plugins** (UI & backend).

**Alternatives:** Port, Cortex, OpsLevel (commercial SaaS).  
**Decision:** Use Backstage OSS to retain flexibility and cost control.

---

## 2. Infrastructure Provisioning
**Chosen:** Terraform + Helm  
**Why:**
- Terraform → industry standard for multi-cloud infra (VPC, DB, S3).
- Helm → Kubernetes-native service packaging.
- Standardization across infra + apps.
- Easy for developers to reuse modules via Scaffolder templates.

**Alternatives:** Pulumi (great DX, but less adoption), AWS CloudFormation (AWS-only).  
**Decision:** Terraform + Helm → **multi-cloud portability** + **K8s-first strategy**.

---

## 3. Continuous Delivery
**Chosen:** ArgoCD (GitOps)  
**Why:**
- Declarative, version-controlled deployments.
- UI for sync status & rollbacks (important for enterprises).
- Multi-cluster and multi-tenancy support.
- Integrates seamlessly with Backstage via plugins.

**Alternatives:** Flux (lightweight, CLI-driven), Spinnaker (heavy).  
**Decision:** ArgoCD for usability + GitOps maturity.

---

## 4. Observability & SRE
**Chosen:** Prometheus, Grafana, Loki, Tempo, Alertmanager  
**Why:**
- CNCF ecosystem → open, proven, scalable.
- Golden Signals (latency, traffic, errors, saturation) auto-dashboards for every service.
- SLO Burn-rate alerts → Google SRE standard.
- Full observability stack: metrics (Prometheus), dashboards (Grafana), logs (Loki), traces (Tempo).

**Alternatives:** Datadog, NewRelic (SaaS, $$$).  
**Decision:** OSS stack for flexibility and enterprise cost savings.

---

## 5. Governance & Security
**Chosen:** OPA (Open Policy Agent) + Gatekeeper, Vault for secrets  
**Why:**
- OPA → policy-as-code across Terraform + Kubernetes.
- Vault → enterprise-grade secrets management.
- Mandatory guardrails (no public S3, restricted instances, quotas).

**Alternatives:** Kyverno (simpler, but less flexible).  
**Decision:** OPA + Vault → best balance of power + enterprise compliance.

---

## 6. FinOps & Cost Controls
**Chosen:** Infracost + Cloud Custodian  
**Why:**
- Infracost → real-time cost estimates **before deployment**.
- Cloud Custodian → continuous scanning & remediation (e.g., stop idle EC2s).
- FinOps visibility integrated into Backstage portal.

**Alternatives:** AWS Trusted Advisor (limited, vendor lock-in).  
**Decision:** OSS FinOps tools → cost visibility + governance without SaaS dependency.

---

## 7. CI/CD for the IDP
**Chosen:** GitHub Actions + Jenkins (fallback)  
**Why:**
- GitHub Actions → modern, cloud-native, easy for dev teams.
- Jenkins → widely adopted in legacy enterprises, fallback option.
- CI/CD pipelines for: build, test, deploy Backstage + plugins.

**Decision:** Dual support to fit both **modern and traditional enterprise workflows**.

---

## 8. Incident Response
**Chosen:** PagerDuty + Slack/MS Teams + Jira  
**Why:**
- PagerDuty → de-facto standard for on-call.
- Slack/MS Teams → where engineers collaborate during incidents.
- Jira → enterprise tracking and postmortem documentation.
- Auto-incident creation from Alertmanager → no human bottlenecks.

**Alternatives:** OpsGenie, ServiceNow (heavier, less dev-friendly).  
**Decision:** Standard trio (PagerDuty + Slack + Jira) → matches enterprise incident workflows.

---

## 9. Guardrails & Approvals
**Chosen:** Guardrail Layer with OPA, Infracost, Approval workflows  
**Why:**
- Developers need speed, enterprises need control.
- Guardrails **before deployment** → prevent waste/security issues.
- Approvals for **high-risk/costly resources** → balance speed vs control.

**Decision:** Guardrails + selective approvals = freedom with governance.

---

## 10. Quotas & Resource Limits
**Chosen:** Kubernetes ResourceQuota + OPA policies  
**Why:**
- Prevents runaway infra sprawl.
- Ensures fair use of cluster/cloud resources per team.
- Aligns with SRE principle of reliability through controlled capacity.

---

## 🔹 Summary
- **Design Principle:** Freedom with Guardrails.  
- **Outcome:** Developers self-service infra/apps, while enterprise teams enforce compliance, cost, and security.  
- **Future-proofing:** Modular, CNCF-native stack ensures flexibility for ML/AI workloads, data pipelines, and cross-cloud adoption.

---
