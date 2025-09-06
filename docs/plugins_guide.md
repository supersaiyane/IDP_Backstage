# Plugins Guide – IDP Portal (Backstage-based)

This guide documents the custom Backstage plugins added to the IDP.

---

## 1. Guardrails Plugin
- Purpose: Displays OPA policy results inside Backstage UI.
- Location: `backstage/packages/plugin-guardrails`
- Backend: `backstage/backend/plugin-terraform`

---

## 2. FinOps (Infracost) Plugin
- Purpose: Shows real-time cost estimates before infra provisioning.
- Location: `backstage/packages/plugin-finops`
- Backend: connects to `infracost breakdown` API.

---

## 3. GitOps Plugin (ArgoCD)
- Purpose: Integrates ArgoCD sync status and health checks into Backstage.
- Location: `backstage/packages/plugin-gitops`
- Displays: app health, sync status, rollback options.

---

## 4. Observability Plugin
- Purpose: Shows Grafana dashboards and Prometheus metrics for each service.
- Location: `backstage/packages/plugin-observability`
- Uses Grafana API and Prometheus queries.

---

## 5. Approvals Plugin
- Purpose: Displays pending approval requests inside Backstage.
- Location: `backstage/packages/plugin-approvals`
- Integrates with Slack + Jira approvals.

---

✅ Plugins make Backstage a **true enterprise portal**, not just a catalog.
