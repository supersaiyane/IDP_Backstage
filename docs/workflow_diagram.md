# Workflow Diagrams – IDP Portal (Backstage-based)

This document describes the **end-to-end workflow** of the IDP Portal, including developer interactions, guardrails, provisioning, observability, and incident automation.

---

## 1. High-Level ASCII Workflow

```
[ Developer (SSO + RBAC) ]
        |
        v
[ Backstage Portal ]
        |
        +---> [ Templates (Scaffolder) ]
                    |
                    v
          [ Guardrail Layer BEFORE Deployment ]
        +------------------------------------+
        | - OPA/Kyverno Policies             |
        | - Infracost (Cost Estimation)      |
        | - Approval Workflow (if needed)    |
        | - Quotas & Resource Limits         |
        +------------------------------------+
                    |
                    v
      [ GitOps Controller (ArgoCD) ]
        |
        +---> [ Terraform Infra Provisioning (DB, S3, VPC) ]
        |
        +---> [ Kubernetes Deployment via Helm ]
        |              +--> [ Microservice Deployed ]
        |              +--> [ Observability Sidecar Configs ]
        |
        v
 [ Observability Stack ]
   - Prometheus
   - Grafana
   - Loki/Tempo
   - Alertmanager
        |
        v
 [ Continuous Compliance Scan ]
   - Cloud Custodian
   - AWS Config / GCP Policy Controller
        |
        v
 [ Incident Automation ]
   - PagerDuty
   - Slack/MS Teams
   - Jira Ticket
```

---

## 2. PlantUML Script

```plantuml
@startuml
title IDP Portal Workflow with Guardrails

actor Developer as Dev

rectangle "Backstage Portal" {
  Dev --> (Login via SSO + RBAC)
  Dev --> (Select Template - Scaffolder)
}

rectangle "Guardrail Layer (Pre-Deployment)" {
  (Select Template - Scaffolder) --> (OPA/Kyverno Policies)
  (Select Template - Scaffolder) --> (Infracost - Cost Estimate)
  (Select Template - Scaffolder) --> (Approval Workflow - High Risk Resources)
  (Select Template - Scaffolder) --> (Quotas & Resource Limits)
}

rectangle "GitOps Controller (ArgoCD)" {
  (OPA/Kyverno Policies) --> (GitOps Sync)
  (Infracost - Cost Estimate) --> (GitOps Sync)
  (Approval Workflow - High Risk Resources) --> (GitOps Sync)
  (Quotas & Resource Limits) --> (GitOps Sync)
}

rectangle "Infrastructure & Deployment" {
  (GitOps Sync) --> (Terraform Infra Provisioning\nDB, S3, VPC, Redis)
  (GitOps Sync) --> (Kubernetes Deployment via Helm)
  (Kubernetes Deployment via Helm) --> (Microservice Deployed)
  (Kubernetes Deployment via Helm) --> (Observability Sidecar Configs)
}

rectangle "Observability Stack" {
  (Microservice Deployed) --> (Prometheus Metrics)
  (Microservice Deployed) --> (Grafana Dashboards)
  (Microservice Deployed) --> (Loki/Tempo Logs & Traces)
  (Microservice Deployed) --> (Alertmanager SLO Alerts)
}

rectangle "Continuous Compliance (Post-Deployment)" {
  (Terraform Infra Provisioning\nDB, S3, VPC, Redis) --> (Cloud Custodian / Config Scan)
  (Kubernetes Deployment via Helm) --> (Policy Controller Scan)
}

rectangle "Incident Automation" {
  (Alertmanager SLO Alerts) --> (PagerDuty Incident)
  (PagerDuty Incident) --> (Slack/MS Teams Channel)
  (PagerDuty Incident) --> (Jira Ticket)
}

@enduml
```

---

## 3. Key Highlights
- **Guardrail-first model**: Prevents unapproved deployments before resources are created.  
- **GitOps-driven**: Declarative, version-controlled workflows.  
- **Observability baked-in**: Every service has Golden Signals dashboards and SLO burn-rate alerts.  
- **Continuous compliance**: Cloud Custodian & Config scans enforce ongoing governance.  
- **Incident automation**: Alerts → PagerDuty (on-call) + Slack (incident channel) + Jira (tracking).  

---
