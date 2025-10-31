#!/bin/bash -e

helm repo add sigstore https://sigstore.github.io/helm-charts || true
helm repo update

helm upgrade --install --create-namespace policy-controller -n cosign-system sigstore/policy-controller --wait

kubectl apply -f cip.yaml

kubectl apply -f deployment.yaml
