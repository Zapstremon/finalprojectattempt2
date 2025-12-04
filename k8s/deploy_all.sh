#!/usr/bin/env bash
set -e

echo "Starting minikube (if not already running)..."
minikube start

echo "Using minikube Docker daemon..."
eval "$(minikube docker-env)"

echo "Building webapp image..."
cd ../app
docker build -t demo-app:latest .

cd ../k8s

echo "Applying ConfigMap and Secrets..."
kubectl apply -f mysql-configmap.yaml
kubectl apply -f mysql-secret.yaml   # assumes you have this already

echo "Applying PersistentVolume and PersistentVolumeClaim..."
kubectl apply -f pv.yaml
kubectl apply -f pvc.yaml

echo "Deploying MySQL..."
kubectl apply -f mysql-deployment.yaml
kubectl apply -f mysql-service.yaml

echo "Deploying webapp..."
kubectl apply -f webapp-deployment.yaml
kubectl apply -f webapp-service.yaml

echo "Deploying Jenkins..."
kubectl apply -f jenkins-deployment.yaml
kubectl apply -f jenkins-service.yaml

echo "Deploying Nexus..."
kubectl apply -f nexus-deployment.yaml
kubectl apply -f nexus-service.yaml

echo
echo "=== ConfigMaps ==="
kubectl get configmaps

echo
echo "=== Deployments ==="
kubectl get deployments

echo
echo "=== Services ==="
kubectl get svc

echo
echo "Done. Use the following to test the webapp:"
echo "curl \$(minikube service webapp-service --url)/users"

