#!/bin/bash

# # Base folder
# mkdir -p idp-portal
# cd idp-portal || exit

# Root files
touch README.md

# Docs
mkdir -p docs
touch docs/architecture_decision.md \
      docs/workflow_diagram.md \
      docs/setup_guide.md \
      docs/plugins_guide.md \
      docs/sre_guardrails.md

# Backstage core
mkdir -p backstage/packages \
         backstage/backend
touch backstage/app-config.yaml \
      backstage/catalog-info.yaml

# Example custom plugins (frontend + backend)
mkdir -p backstage/packages/plugin-guardrails \
         backstage/packages/plugin-finops \
         backstage/packages/plugin-gitops \
         backstage/packages/plugin-observability \
         backstage/backend/plugin-terraform \
         backstage/backend/plugin-approvals

# Infra
mkdir -p infra/terraform/vpc \
         infra/terraform/rds \
         infra/terraform/s3 \
         infra/terraform/monitoring \
         infra/helm-charts/microservice-template \
         infra/helm-charts/observability \
         infra/helm-charts/backstage \
         infra/argocd-apps
touch infra/argocd-apps/backstage-app.yaml \
      infra/argocd-apps/microservice-template-app.yaml \
      infra/argocd-apps/observability-app.yaml

# Guardrails
mkdir -p guardrails/opa-policies \
         guardrails/kyverno-policies \
         guardrails/infracost \
         guardrails/approvals
touch guardrails/opa-policies/no-public-s3.rego \
      guardrails/opa-policies/enforce-labels.rego \
      guardrails/opa-policies/restrict-instance-types.rego \
      guardrails/opa-policies/quotas.rego

# Observability
mkdir -p observability/prometheus \
         observability/grafana-dashboards \
         observability/alertmanager \
         observability/logging-tracing
touch observability/prometheus/slo-burn-rates.yaml \
      observability/grafana-dashboards/golden-signals.json \
      observability/grafana-dashboards/service-template.json \
      observability/alertmanager/incident-routing.yaml

# CI/CD
mkdir -p ci-cd/github-actions \
         ci-cd/jenkins
touch ci-cd/github-actions/build-backstage.yaml \
      ci-cd/github-actions/deploy-backstage.yaml \
      ci-cd/github-actions/test-plugins.yaml \
      ci-cd/jenkins/Jenkinsfile

# Compliance
mkdir -p compliance/cloud-custodian \
         compliance/scans
touch compliance/cloud-custodian/s3-no-public.yml \
      compliance/cloud-custodian/idle-ec2-shutdown.yml \
      compliance/cloud-custodian/cost-tagging.yml

# Incident automation
mkdir -p incident-automation/pagerduty \
         incident-automation/slack-bots \
         incident-automation/jira-integration

echo "✅ IDP Portal repo structure created successfully!"
