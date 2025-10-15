#!/bin/bash

PROJECT="f-pachecogajardo-dev"

echo "=== Setup GitOps Pipeline ==="

oc project $PROJECT

echo "1. ServiceAccount..."
oc create serviceaccount pipeline || true
oc adm policy add-scc-to-user privileged -z pipeline
oc adm policy add-role-to-user edit -z pipeline

echo "2. PostgreSQL..."
oc apply -f pipelines/postgresql.yaml

echo "3. Pipeline..."
oc apply -f pipelines/pipeline.yaml
oc apply -f pipelines/trigger.yaml

echo "4. Webhook secret..."
oc create secret generic github-secret --from-literal=secretToken=webhook-secret-123 || true

echo "5. Exposing webhook..."
oc expose service el-poc-openshift-listener || true

sleep 3
WEBHOOK_URL=$(oc get route el-poc-openshift-listener -o jsonpath='{.spec.host}')

echo ""
echo "✅ Setup complete!"
echo ""
echo "🔗 Webhook URL: https://$WEBHOOK_URL"
echo "🔑 Secret: webhook-secret-123"
echo ""
echo "Configure in GitHub:"
echo "https://github.com/fpachecog/poc-openshift/settings/hooks"