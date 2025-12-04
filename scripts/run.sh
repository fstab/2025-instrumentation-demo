#!/bin/bash

set -e

# `registry` is the name of the service installed by the minikube registry add-on.
# To verify, run
#
# kubectl get svc --namespace kube-system
#
# The --insecure-registry param will allow minikube to pull images from that registry
# with http rather than https.

minikube start --nodes 2 --insecure-registry registry:5000
minikube addons enable registry

# To push images from our host into the minikube registry we need two things:
#
# First, an entry in /etc/hosts.
# Run `minikube ip` and add a name `registry` for that IP:
#
# 192.168.39.128 registry
#
# Second, add create a file /etc/containers/registries.conf.d/minikube.conf
# with the following content
#
# [[registry]]
# location = "registry:5000"
# insecure = true
#
# This will allow pushing to the registry with http rather than https.

podman tag 2025-instrumentation-demo/database registry:5000/2025-instrumentation-demo/database
podman push registry:5000/2025-instrumentation-demo/database

podman tag 2025-instrumentation-demo/grot-db registry:5000/2025-instrumentation-demo/grot-db
podman push registry:5000/2025-instrumentation-demo/grot-db

podman tag 2025-instrumentation-demo/frontend registry:5000/2025-instrumentation-demo/frontend
podman push registry:5000/2025-instrumentation-demo/frontend

kubectl apply -f deploy/mysql.yaml
kubectl apply -f deploy/grot-db.yaml
