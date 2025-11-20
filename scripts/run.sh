#!/bin/bash

minikube start --nodes 2

# How to push docker images to a multi-node minikube cluster:
# https://minikube.sigs.k8s.io/docs/handbook/pushing/
#
# Note: This requires to configure `minikube ip` as an insecure registry.
# Create a file /etc/containers/registries.conf.d/minikube.conf with the following content
#
# [[registry]]
# location = "192.168.39.29:5000"
# insecure = true
#
# The ip address is from `minikube ip`.

minikube addons enable registry

podman tag 2025-instrumentation-demo/database $(minikube ip):5000/2025-instrumentation-demo/database
podman push $(minikube ip):5000/2025-instrumentation-demo/database

kubectl apply -f deploy/mysql.yaml