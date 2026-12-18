#!/usr/bin/env bash
set -e

install -D -m 644 /tmp/k3s-config.yaml /etc/rancher/k3s/config.yaml

mkdir -p /etc/rancher/k3s/config.yaml.d
echo "node-ip: $NODE_IP" > /etc/rancher/k3s/config.yaml.d/10-node.yaml

# Copy app and ingress files into server manifests, so that they are auto-deployed.
mkdir -p /var/lib/rancher/k3s/server/manifests
cp /tmp/apps/*.yaml /var/lib/rancher/k3s/server/manifests
cp /tmp/ingress.yaml /var/lib/rancher/k3s/server/manifests

# Add alias 'k' to kubectl
curl -fsSL https://get.k3s.io | sh -s - server
echo "alias k=kubectl" > /etc/profile.d/k.sh
