#!/bin/bash
# OpenShift cluster health check
echo "=== OpenShift Cluster Health ==="

echo "--- Nodes ---"
oc get nodes -o wide

echo ""
echo "--- Node conditions ---"
oc get nodes -o json | jq -r '.items[] | .metadata.name + " " + (.status.conditions[] | select(.type=="Ready") | .status)'

echo ""
echo "--- Cluster Operators ---"
oc get co | grep -v "True.*False.*False"

echo ""
echo "--- Failed Pods ---"
oc get pods --all-namespaces | grep -vE "Running|Completed|Succeeded"

echo ""
echo "--- Certificate Expiry ---"
oc -n openshift-authentication get secret v4-0-config-system-router-certs -o json     | jq -r '.data | to_entries[] | .value' | base64 -d     | openssl x509 -noout -enddate 2>/dev/null | head -3
